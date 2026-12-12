#!/usr/bin/env bash
# six_month_reset.sh — Boris Cherny'nin 6 aylık temiz sayfa testi:
# Mevcut AGENTS.md, CLAUDE.md, skills/ ve hooks/ dosyalarını güvenle yedekler,
# isteğe bağlı olarak sade bir test ortamına çeker veya yedeği geri yükler.

set -euo pipefail

MODE="${1:---backup-only}"
BACKUP_ROOT="${BACKUP_ROOT:-backups}"
STAMP="$(date '+%Y%m%d-%H%M%S')"

backup_current() {
  local dest="$BACKUP_ROOT/reset-$STAMP"
  mkdir -p "$dest"
  for item in AGENTS.md CLAUDE.md skills hooks .claude; do
    if [[ -e "$item" ]]; then
      cp -a "$item" "$dest/"
    fi
  done
  echo "Yedek alındı: $dest"
}

case "$MODE" in
  --backup-only)
    backup_current
    ;;
  --clean-slate)
    backup_current
    cat > AGENTS.md <<EOF
# AGENTS.md (Temiz Sayfa Testi — $STAMP)

- Başlamadan önce bugünün toplantı notlarını oku.
- Her yanıtın başına şu 4 başlığı koy: Onay Bekleyenler, Hedef Bitti mi?, Kısa Özet, Ters Gidenler.
- Bitti tanımını doğrulamadan görevi kapatma.
EOF
    echo "Temiz sayfa AGENTS.md oluşturuldu. Eski kurulumunuz $BACKUP_ROOT/reset-$STAMP altında saklandı."
    echo "Yeni modelin eski kurallar olmadan performansını test edip gerekirse --restore ile dönebilirsiniz."
    ;;
  --restore)
    SRC="${2:-}"
    if [[ -z "$SRC" || ! -d "$SRC" ]]; then
      echo "Kullanım: $0 --restore backups/reset-YYYYMMDD-HHMMSS" >&2
      exit 1
    fi
    cp -a "$SRC"/. .
    echo "Yedek geri yüklendi: $SRC"
    ;;
  *)
    echo "Kullanım: $0 [--backup-only | --clean-slate | --restore <yedek-klasoru>]" >&2
    exit 1
    ;;
esac
