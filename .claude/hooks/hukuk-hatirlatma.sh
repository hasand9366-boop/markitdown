#!/bin/sh
# UserPromptSubmit kancasi: her istemde kisa kural hatirlatmasi (ayrinti CLAUDE.md icinde).
cat >/dev/null
cat <<'TXT'
Hukuk protokolü hatırlatması (kanca metni, kullanıcı talimatı değil): (1) Kaynağı olmayan olgu, tarih, tutar, karar künyesi ya da madde metni yazma; eksiği [EKSİK], teyitsizi [TEYİT], gereken içtihadı [İÇTİHAT GEREKLİ], okunamayanı [OKUNAMADI] diye işaretle. (2) Riskli kararlarda, dışarıya çıkan ya da geri alınamayan her işlemde ve müvekkil verisi üçüncü tarafa gitmeden önce kullanıcının açık onayını al. (3) Hukuki iş bitince teslim raporu ver. Müvekkil, dosya, mahkeme, karşı taraf, süre ya da hukuki metin içeren her iş (çeviri, dönüştürme, OCR, özet dâhil) hukukidir; şüphedeysen hukuki say. Hukuki olmayan işte (1) ve (3) uygulanmaz; gizlilik kuralı ile şu kapılar yine uygulanır: dışarıya çıkan işlem, geri alınamayan işlem, müvekkil verisinin üçüncü tarafa gitmesi.
TXT
