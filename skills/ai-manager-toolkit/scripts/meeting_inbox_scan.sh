#!/usr/bin/env bash
# meeting_inbox_scan.sh — meetings/ klasöründeki bugünün (veya verilen tarihin)
# toplantı notlarını tarar, kararları ve açık görevleri (- [ ]) çıkarır.

set -euo pipefail

MEETINGS_DIR="${1:-meetings}"
TARGET_DATE="${2:-$(date '+%Y-%m-%d')}"

if [[ ! -d "$MEETINGS_DIR" ]]; then
  echo "Bilgi: '$MEETINGS_DIR' klasörü bulunamadı. Oluşturmak için: mkdir -p $MEETINGS_DIR" >&2
  exit 1
fi

mapfile -t FILES < <(find "$MEETINGS_DIR" -maxdepth 2 -type f -name "*${TARGET_DATE}*.md" | sort)

echo "# Toplantı Bağlam & Görev Taraması ($TARGET_DATE)"
echo

if (( ${#FILES[@]} == 0 )); then
  echo "Bugün ($TARGET_DATE) tarihli toplantı notu bulunamadı."
  exit 0
fi

TOTAL_TASKS=0

for f in "${FILES[@]}"; do
  echo "## Kaynak: \`$f\`"
  echo

  echo "### Alınan Kararlar"
  decisions=$(awk '/^##[[:space:]]*Kararlar/{flag=1;next}/^##/{flag=0}flag' "$f" | grep -E '^[[:space:]]*[-*]' || true)
  if [[ -n "$decisions" ]]; then
    echo "$decisions"
  else
    echo "- (Karar bölümü işaretlenmemiş)"
  fi
  echo

  echo "### Açık Görevler (Taslak Adayları)"
  tasks=$(grep -E '^[[:space:]]*-[[:space:]]*\[[[:space:]]\]' "$f" || true)
  if [[ -n "$tasks" ]]; then
    echo "$tasks"
    count=$(echo "$tasks" | wc -l | tr -d ' ')
    TOTAL_TASKS=$((TOTAL_TASKS + count))
  else
    echo "- (Açık görev yok)"
  fi
  echo
done

echo "---"
echo "**Toplam Açık Görev:** $TOTAL_TASKS"
echo "**Ajan Talimatı:** Yukarıdaki görevlerden doğrudan taslaklayabileceklerini ayıkla; hiçbir şeyi göndermeden onay için hazır taslak üret."
