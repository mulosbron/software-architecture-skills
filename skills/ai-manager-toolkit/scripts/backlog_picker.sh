#!/usr/bin/env bash
# backlog_picker.sh — "Hiç Vakit Bulamadıklarım" listesini yönetir ve seçilen
# bir işi yeni bir SKILL.md iskeletine dönüştürür (Alışkanlık 4).

set -euo pipefail

BACKLOG_FILE="${BACKLOG_FILE:-backlog.md}"
SKILLS_DIR="${SKILLS_DIR:-skills}"

usage() {
  cat <<EOF
Kullanım:
  $0 --list                       Backlog maddelerini listeler
  $0 --add "Görev açıklaması"     Listeye yeni ertelenmiş iş ekler
  $0 --scaffold <skill-slug>      skills/<skill-slug>/SKILL.md iskeleti açar
EOF
}

ensure_backlog() {
  if [[ ! -f "$BACKLOG_FILE" ]]; then
    cat > "$BACKLOG_FILE" <<EOF
# Hiç Vakit Bulamadıklarım (Backlog)

- [ ] Son 6 ayın destek kayıtlarını okuyup müşterilerin en çok takıldığı 5 konuyu raporla
- [ ] Aylardır aranmamış eski müşteriler için kişiselleştirilmiş dönüş e-postası taslakları hazırla
EOF
  fi
}

case "${1:-}" in
  --list)
    ensure_backlog
    echo "=== Ertelenmiş İşler ($BACKLOG_FILE) ==="
    nl -ba "$BACKLOG_FILE"
    ;;
  --add)
    shift
    ITEM="${*:-}"
    if [[ -z "$ITEM" ]]; then
      echo "Hata: Eklenecek görev metnini yazın." >&2
      exit 1
    fi
    ensure_backlog
    echo "- [ ] $ITEM" >> "$BACKLOG_FILE"
    echo "Eklendi: $ITEM"
    ;;
  --scaffold)
    SLUG="${2:-}"
    if [[ -z "$SLUG" || ! "$SLUG" =~ ^[a-z0-9-]+$ ]]; then
      echo "Hata: Geçerli bir skill adı girin (küçük harf, rakam ve tire; örn: musteri-takip)." >&2
      exit 1
    fi
    TARGET="$SKILLS_DIR/$SLUG/SKILL.md"
    if [[ -f "$TARGET" ]]; then
      echo "Hata: Bu skill zaten var: $TARGET" >&2
      exit 1
    fi
    mkdir -p "$SKILLS_DIR/$SLUG"
    cat > "$TARGET" <<EOF
---
name: $SLUG
description: [Bu skillin ne yaptığını ve hangi tetikleyici ifadelerde çalışacağını 1-2 cümleyle yazın]
---

# $SLUG

## Hedef
[Nihai çıktının ne olduğunu tanımla.]

## Amaç (Neden)
[Bu çıktının hangi iş problemini çözdüğünü açıkla.]

## Sınırlar
- [Sınır 1] — *Sebep:* [Gerekçe]

## Bitti Tanımı (Öz-Kontrol)
- [Ajan durmadan önce neyi doğrulamalı?]
EOF
    echo "Yeni skill iskeleti oluşturuldu: $TARGET"
    ;;
  *)
    usage
    exit 1
    ;;
esac
