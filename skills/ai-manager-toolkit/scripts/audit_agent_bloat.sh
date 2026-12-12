#!/usr/bin/env bash
# audit_agent_bloat.sh — AGENTS.md / CLAUDE.md, skills ve hooks için şişme,
# tekrar eden kural ve bağıran (ALL-CAPS) ifade denetimi yapar.

set -euo pipefail

TARGET_DIR="${1:-.}"
REPORT_FILE="${2:-detox-report.md}"
MAX_LINES=150

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Hata: Hedef klasör bulunamadı: $TARGET_DIR" >&2
  exit 1
fi

TOTAL_BYTES=0
TOTAL_FILES=0

{
  echo "# Sistem Detox & Şişme Raporu"
  echo
  echo "- **Tarih:** $(date '+%Y-%m-%d %H:%M')"
  echo "- **Taranan Dizin:** \`$TARGET_DIR\`"
  echo "- **Önerilen Kural Dosyası Sınırı:** <= $MAX_LINES satır"
  echo
  echo "## 1. Kural ve Skill Dosyası Boyutları"
  echo
  echo "| Dosya | Satır | Tahmini Token (~4 kar/token) | Durum |"
  echo "| :--- | ---: | ---: | :--- |"

  while IFS= read -r -d '' file; do
    lines=$(wc -l < "$file" | tr -d ' ')
    bytes=$(wc -c < "$file" | tr -d ' ')
    tokens=$(( (bytes + 3) / 4 ))
    TOTAL_BYTES=$((TOTAL_BYTES + bytes))
    TOTAL_FILES=$((TOTAL_FILES + 1))

    status="Temiz"
    if (( lines > MAX_LINES )); then
      status="Şişmiş (Budama önerilir)"
    elif (( lines == 0 )); then
      status="Boş (Silinebilir)"
    fi

    rel="${file#"$TARGET_DIR"/}"
    echo "| \`$rel\` | $lines | ~$tokens | $status |"
  done < <(find "$TARGET_DIR" -maxdepth 4 -type f \( -name "AGENTS.md" -o -name "CLAUDE.md" -o -name "SKILL.md" \) -print0 | sort -z)

  echo
  echo "## 2. Bağıran / Sert İfade Taraması (Alışkanlık 1)"
  echo
  shouting_hits=$(grep -rnE '(KESİNLİKLE|ASLA|ÇOK ÖNEMLİ|MUTLAKA|CRITICAL|MUST NEVER|DO NOT EVER|ALWAYS MUST)' \
    "$TARGET_DIR" --include="AGENTS.md" --include="CLAUDE.md" --include="SKILL.md" 2>/dev/null || true)

  if [[ -n "$shouting_hits" ]]; then
    echo "Yeni modellerde aşırı tepkiye yol açabilecek sert ifadeler bulundu (sakin + gerekçeli dile çevirin):"
    echo
    echo '```text'
    echo "$shouting_hits"
    echo '```'
  else
    echo "Sert veya bağıran ifade bulunmadı."
  fi

  echo
  echo "## 3. Tekrar Eden Kural Satırları (Kopya Adayları)"
  echo
  dupes=$(find "$TARGET_DIR" -maxdepth 4 -type f \( -name "AGENTS.md" -o -name "CLAUDE.md" -o -name "SKILL.md" \) -print0 \
    | xargs -0 -r grep -hE '^[[:space:]]*[-*][[:space:]]+' 2>/dev/null \
    | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' \
    | sort | uniq -cd | sort -nr || true)

  if [[ -n "$dupes" ]]; then
    echo '```text'
    echo "$dupes"
    echo '```'
  else
    echo "Tekrar eden madde bulunmadı."
  fi

  echo
  echo "## 4. Özet Yük"
  echo
  est_total_tokens=$(( (TOTAL_BYTES + 3) / 4 ))
  echo "- **Toplam Taranan Dosya:** $TOTAL_FILES"
  echo "- **Her Oturumda Potansiyel Bağlam Yükü:** ~$est_total_tokens token ($TOTAL_BYTES bayt)"
} > "$REPORT_FILE"

echo "Detox raporu oluşturuldu: $REPORT_FILE"
