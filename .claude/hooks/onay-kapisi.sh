#!/bin/sh
# PreToolUse kancasi: disariya cikan ya da geri alinamayan islemlerde kullanicidan acik onay
# ister. Karar vermez, yalnizca onay penceresini zorunlu kilar. Arac adina ve komut metnine
# bakar; her yolu yakalayamaz (ornegin web aramasi, takma adla push). Yakalamadigi yerde
# onayi istemek CLAUDE.md kurallarina gore asistanin isidir.
in=$(cat)
name=$(printf '%s' "$in" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
[ -n "$name" ] || exit 0

ask() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"%s"}}\n' "$1"
  exit 0
}

case "$name" in
  Bash)
    # JSON icindeki satir sonu ve sekme kacislari bosluga cevrilir; cok satirli komutlar da yakalanir.
    flat=$(printf '%s' "$in" | sed 's/\\[nrt]/ /g')
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+push([^[:alnum:]_-]|$)'; then
      ask "Onay kapisi: uzak depoya gonderim (git push). Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])gh[[:space:]]+(pr|issue|gist|release|repo)[[:space:]]+(create|comment|edit|review|merge|close|delete|fork|upload|sync)([^[:alnum:]_-]|$)'; then
      ask "Onay kapisi: GitHub uzerinde yayin (gh). Depo herkese aciksa icerik herkesce gorulur; muvekkil verisi olmadigini dogrulayin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])curl[[:space:]]([^|;&]*[[:space:]])?(-F|--form|--form-string|-T|--upload-file|(-d|--data|--data-binary|--data-raw)[[:space:]=]+@)'; then
      ask "Onay kapisi: curl ile dosya ya da form gonderimi. Hedefi ve icerigi kontrol edin."
    fi
    exit 0 ;;
  mcp__*) ;;
  *) exit 0 ;;
esac

case "$name" in
  mcp__claude-code-remote__create_trigger|mcp__claude-code-remote__update_trigger|mcp__claude-code-remote__fire_trigger|mcp__claude-code-remote__create_session)
    ask "Onay kapisi: zamanlanmis gorev ya da yeni oturum; ileride kendiliginden islem yapabilir." ;;
  # Oturumun diger yonetim araclari; ortam degisiklikleri zaten ayri onay karti gosterir.
  mcp__claude-code-remote__*) exit 0 ;;
  mcp__plugin_gc-ai_*|mcp__plugin_lawdiver_*|mcp__plugin_cocounsel-legal_*)
    ask "Onay kapisi: harici hukuk yapay zeka servisi. Belge ya da sorgu ucuncu tarafa gider; muvekkil verisi icermedigini dogrulayin." ;;
esac

op=${name##*__}
case "$op" in
  # Kopya uzerinde calisan, disariya bir sey gondermeyen islem.
  pdf_delete_pages) exit 0 ;;
  request_access) ask "Onay kapisi: dosya sahibine erisim istegi gonderilecek." ;;
  update_event) ask "Onay kapisi: mevcut takvim kaydi degistiriliyor; davetli varsa bildirim gider. Son gun kaydi erteleniyorsa dayanagini kontrol edin." ;;
  create_event)
    if printf '%s' "$in" | tr '\n' ' ' | grep -Eq '"(attendees|attendeeEmails)"[[:space:]]*:[[:space:]]*\[[[:space:]]*[{"]'; then
      ask "Onay kapisi: takvim kaydinda davetli var, davet gonderilecek. Davetlileri ve metni kontrol edin."
    fi
    exit 0 ;;
  push_files|create_or_update_file|create_pull_request|update_pull_request|issue_write|sub_issue_write|pull_request_review_write|create_repository|fork_repository|actions_run_trigger)
    ask "Onay kapisi: uzak depoya ya da GitHub'a yaziliyor. Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin." ;;
  asset_add_file) ask "Onay kapisi: dosya ucuncu taraf servise yukleniyor. Muvekkil verisi icerip icermedigini kontrol edin." ;;
  update_file) ask "Onay kapisi: mevcut dosya degistiriliyor, tasiniyor ya da yeniden adlandiriliyor. Hedefi kontrol edin." ;;
esac

if printf '%s' "$op" | grep -Eq '(^|_)(send|reply|forward|share|invite|respond|post|publish|submit|comment|sign|signature|envelope|upload)(_|$)'; then
  ask "Onay kapisi: bu islem disariya cikiyor (gonderim, paylasim, yukleme ya da yayin). Aliciyi, icerigi ve ekleri kontrol edin."
fi
if printf '%s' "$op" | grep -Eq '(^|_)(delete|trash|merge)(_|$)'; then
  ask "Onay kapisi: bu islem geri alinamayabilir (silme, cop kutusu ya da birlestirme). Hedefi kontrol edin."
fi
exit 0
