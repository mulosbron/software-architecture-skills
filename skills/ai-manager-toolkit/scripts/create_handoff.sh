#!/usr/bin/env bash
# create_handoff.sh — Model değiştirmeden veya yeni sohbete geçmeden önce
# prompt cache maliyetini önlemek için temiz bir HANDOFF.md dosyası üretir.

set -euo pipefail

GOAL="${1:-"[Mevcut hedefi 1-2 cümleyle yazın]"}"
OUT_FILE="${2:-HANDOFF.md}"
TIMESTAMP="$(date '+%Y-%m-%d %H:%M')"

GIT_BRANCH="Git deposu değil"
GIT_STATUS="Yok"
RECENT_COMMITS="Yok"

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  GIT_BRANCH="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'bilinmiyor')"
  GIT_STATUS="$(git status --short 2>/dev/null || true)"
  [[ -z "$GIT_STATUS" ]] && GIT_STATUS="Çalışma ağacı temiz"
  RECENT_COMMITS="$(git log -n 5 --oneline 2>/dev/null || echo 'Henüz commit yok')"
fi

cat > "$OUT_FILE" <<EOF
# Oturum Devir Teslim Özeti (HANDOFF)

> **Not:** Model değiştirirken veya bağlam şiştiğinde aynı sohbette devam etmek yerine bu dosyayı yeni sohbete yapıştırıp temiz sayfadan devam edin.

- **Oluşturulma:** $TIMESTAMP
- **Dal (Branch):** \`$GIT_BRANCH\`

## 1. Ana Hedef ve Amaç
- **Hedef:** $GOAL
- **Amaç (Neden):** [Bu işin hangi karar veya problem için yapıldığını ekleyin]

## 2. Alınan Kesin Kararlar
- [Karar 1]
- [Karar 2]

## 3. Denenip Elenen Yaklaşımlar (Tekrar Etme)
- [İşe yaramayan yöntem ve sebebi]

## 4. Mevcut Kod / Dosya Durumu
\`\`\`text
$GIT_STATUS
\`\`\`

### Son Commitler
\`\`\`text
$RECENT_COMMITS
\`\`\`

## 5. Bitti Tanımı ve Sıradaki Tek Adım
- **Sıradaki Adım:** [Yeni oturumun ilk yapması gereken iş]
- **Doğrulama Kriteri:** [İşin bittiğini kanıtlayacak test veya kontrol]
EOF

echo "Devir teslim dosyası hazır: $OUT_FILE"
