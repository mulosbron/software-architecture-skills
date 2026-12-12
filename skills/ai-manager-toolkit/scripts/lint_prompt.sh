#!/usr/bin/env bash
# lint_prompt.sh — Bir komutu 4 parçalı yönetici çerçevesine göre denetler:
# 1) Hedef, 2) Amaç/Neden, 3) Sakin Sınırlar, 4) Bitti Tanımı + bağıran ifade uyarısı.

set -euo pipefail

if [[ "${1:-}" == "" || "${1:-}" == "-" ]]; then
  CONTENT="$(cat)"
else
  if [[ ! -f "$1" ]]; then
    echo "Hata: Dosya bulunamadı: $1" >&2
    exit 1
  fi
  CONTENT="$(cat "$1")"
fi

SCORE=0
WARNINGS=0

echo "=== 4 Parçalı Yönetici Komut Denetimi ==="

# 1. Hedef kontrolü (en az 40 karakterlik anlamlı içerik)
if (( ${#CONTENT} >= 40 )); then
  echo "[OK] 1. Hedef içeriği mevcut (${#CONTENT} karakter)."
  SCORE=$((SCORE + 1))
else
  echo "[EKSİK] 1. Hedef çok kısa; ne istediğinizi tam kapsayacak şekilde yazın."
  WARNINGS=$((WARNINGS + 1))
fi

# 2. Amaç / Neden kontrolü
if echo "$CONTENT" | grep -iqE '(çünkü|amaç|amacıyla|neden|için istiyorum|görmek istiyorum|because|purpose|goal|why|so that)'; then
  echo "[OK] 2. Amaç / Neden ifadesi tespit edildi."
  SCORE=$((SCORE + 1))
else
  echo "[EKSİK] 2. Amaç (Neden) yok: Bu çıktıyı neden istediğinizi ekleyin."
  WARNINGS=$((WARNINGS + 1))
fi

# 3. Sınır kontrolü
if echo "$CONTENT" | grep -iqE '(sınır|dokunma|kullanma|sadece|haricinde|gönderme|boundary|only use|do not touch|constraint|scope)'; then
  echo "[OK] 3. Sınır / kapsam kuralı tespit edildi."
  SCORE=$((SCORE + 1))
else
  echo "[UYARI] 3. Sınır belirtilmemiş: 1-2 kritik sınır eklemek sapmayı azaltır."
  WARNINGS=$((WARNINGS + 1))
fi

# 4. Bitti tanımı kontrolü
if echo "$CONTENT" | grep -iqE '(bitirme|doğrula|kontrol et|alıntı|test|bitti tanımı|definition of done|verify|before finishing|check)'; then
  echo "[OK] 4. Bitti tanımı / öz-kontrol kriteri tespit edildi."
  SCORE=$((SCORE + 1))
else
  echo "[EKSİK] 4. Bitti tanımı yok: Modelin kendi işini nasıl doğrulayacağını yazın."
  WARNINGS=$((WARNINGS + 1))
fi

# 5. Bağıran / sert ifade kontrolü
SHOUTING="$(echo "$CONTENT" | grep -oE '(KESİNLİKLE|ASLA|ÇOK ÖNEMLİ|MUTLAKA|CRITICAL|MUST NEVER|DO NOT EVER|[A-ZÇĞİÖŞÜ]{6,})' | sort -u | tr '\n' ' ' || true)"
if [[ -n "$SHOUTING" ]]; then
  echo "[UYARI] Sert veya BÜYÜK HARF ifadeler bulundu: $SHOUTING"
  echo "        -> Sakin bir dil ve gerekçe ile değiştirmeniz önerilir."
  WARNINGS=$((WARNINGS + 1))
else
  echo "[OK] Üslup sakin (bağıran ifade yok)."
fi

echo "-----------------------------------------"
echo "Skor: $SCORE/4 | Uyarı: $WARNINGS"

if (( SCORE < 3 )); then
  exit 2
fi
