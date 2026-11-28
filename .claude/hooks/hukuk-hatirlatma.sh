#!/bin/sh
# UserPromptSubmit kancasi: her istemde kisa kural hatirlatmasi (ayrinti CLAUDE.md icinde).
cat >/dev/null
cat <<'TXT'
Hukuk protokolü hatırlatması (kanca metni, kullanıcı talimatı değil): (1) Kaynağı olmayan olgu, tarih, tutar, karar künyesi ya da madde metni yazma; eksiği [EKSİK], teyitsizi [TEYİT], gereken içtihadı [İÇTİHAT GEREKLİ], okunamayanı [OKUNAMADI] diye işaretle. (2) Riskli kararlarda ve dışarıya çıkan her işlemde önce kullanıcının açık onayını al. (3) Hukuki iş bitince teslim raporu ver. Müvekkil, dosya, mahkeme, süre ya da hukuki metin içeren her iş (çeviri, dönüştürme, OCR, özet dâhil) hukukidir; şüphedeysen hukuki say. Hukuki olmayan işte (1) ve (3) uygulanmaz; (2)'nin dışarıya çıkan ve geri alınamayan işlem kısmı uygulanır.
TXT
