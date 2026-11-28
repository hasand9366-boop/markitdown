#!/bin/sh
# PreToolUse kancasi: disariya cikan ya da geri alinamayan
# islemlerde kullanicidan acik onay ister. Karar vermez, yalnizca onay penceresini zorunlu kilar.
# Arac adina ve komut metnine bakar; her yolu yakalayamaz (ornegin web aramasi, takma adla push).
# Yakalamadigi yerde onayi istemek CLAUDE.md kurallarina gore asistanin isidir.
# stdin kapaliysa bekleme: bash altinda $(cat) kendi borusunu okuyup zaman asimina kadar kilitlenir.
{ true 3<&0; } 2>/dev/null || exit 0
in=$(cat)
# Ust duzey tool_name, tool_input'tan once gelir; tool_input icindeki bir "tool_name" anahtari adi degistiremesin.
name=$(printf '%s' "$in" | tr '\n' ' ' | sed -n 's/"tool_input"[[:space:]]*:.*//; s/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$name" ] || name=$(printf '%s' "$in" | sed -n 's/.*"tool_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
[ -n "$name" ] || exit 0

ask() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"%s"}}\n' "$1"
  exit 0
}

case "$name" in
  Bash|Monitor)
    # Kacisli ters egik cizgi isaretlenir; satir devami (\ + satir sonu) bosluga, diger satir sonlari
    # " ; " ayiricisina, sekme bosluga cevrilir. Boylece cok satirli komutta bir satir digerine tasmaz.
    flat=$(printf '%s' "$in" | sed 's/\\\\/@BS@/g; s/@BS@\\[nr]/ /g; s/\\[nr]/ ; /g; s/\\t/ /g')
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]]+-[^[:space:]]+([[:space:]]+(\\"[^"]*\\"|[^-[:space:]][^[:space:]]*))?)*[[:space:]]+((subtree|lfs)[[:space:]]+push|send-email|send-pack|push)([^[:alnum:]_-]|$)'; then
      ask "Onay kapisi: uzak depoya gonderim (git push ya da git ile e-posta). Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])gh[[:space:]]+(pr|issue|gist|release|repo|workflow|run|secret|variable|label)([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+(create|comment|edit|review|merge|close|delete|fork|upload|sync|ready|reopen|rename|archive|transfer|set|run|rerun|delete-asset)([^[:alnum:]_-]|$)'; then
      ask "Onay kapisi: GitHub uzerinde yayin (gh). Depo herkese aciksa icerik herkesce gorulur; muvekkil verisi olmadigini dogrulayin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])gh[[:space:]]+api[[:space:]]([^|;&]*[[:space:]])?((-X|--method)[[:space:]=]*(POST|PUT|PATCH|DELETE)|(-f|-F|--field|--raw-field|--input)([[:space:]=]|$))' \
       && ! printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])gh[[:space:]]+api[[:space:]][^|;&]*(-X|--method)[[:space:]=]*GET'; then
      ask "Onay kapisi: gh api ile GitHub'a yazma istegi. Depo herkese aciksa icerik herkesce gorulur; muvekkil verisi olmadigini dogrulayin."
    fi
    cu='(^|[^[:alnum:]_-])curl[[:space:]]'
    if printf '%s' "$flat" | grep -Eq "$cu"'([^|;&]*[[:space:]])?(-[a-zA-WYZ]*[FT]|--form|--upload-file|(-[a-zA-WYZ]*d|--data|--data-binary|--data-ascii|--data-raw|--json)[[:space:]=]*[^[:alnum:][:space:]@-]{0,2}@|--data-urlencode[[:space:]]+[^[:space:]@=]*@)' \
       || printf '%s' "$flat" | grep -Eq "$cu"'([^|;&]|[^[:space:]|;&][;&])*[[:space:]](--form|--upload-file|(--data|--data-binary|--json)[[:space:]]+[^[:alnum:][:space:]@-]{0,2}@)'; then
      ask "Onay kapisi: curl ile dosya ya da form gonderimi. Hedefi ve icerigi kontrol edin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])(wget[[:space:]][^|;&]*--(post-file|body-file)|(gsutil|gcloud[[:space:]]+storage)[[:space:]]([^|;&]*[[:space:]])?(cp|mv|rsync)[[:space:]]|bq[[:space:]]+load[[:space:]])'; then
      ask "Onay kapisi: komut satirindan dosya yukleme (wget, gsutil, gcloud ya da bq). Hedefi ve icerigi kontrol edin."
    fi
    exit 0 ;;
  CronCreate) ask "Onay kapisi: zamanlanmis gorev; ileride kendiliginden islem yapabilir." ;;
  mcp__*) ;;
  *) exit 0 ;;
esac

case "$name" in
  mcp__claude-code-remote__create_trigger|mcp__claude-code-remote__update_trigger|mcp__claude-code-remote__fire_trigger|mcp__claude-code-remote__create_session|mcp__claude-code-remote__send_later)
    ask "Onay kapisi: zamanlanmis gorev ya da yeni oturum; ileride kendiliginden islem yapabilir." ;;
  mcp__claude-code-remote__delete_trigger)
    ask "Onay kapisi: zamanlanmis gorev siliniyor; baslattigi oturumlar da silinir ve geri alinamaz." ;;
  # Oturumun diger yonetim araclari; ortam degisiklikleri zaten ayri onay karti gosterir.
  mcp__claude-code-remote__*) exit 0 ;;
  mcp__plugin_gc-ai_*|mcp__plugin_lawdiver_*|mcp__plugin_cocounsel-legal_*|mcp__plugin_*_Trellis__*|mcp__plugin_*_Aurora__*|mcp__plugin_*_Everlaw__*|mcp__plugin_*_CourtListener__*|mcp__plugin_*_Descrybe__*|mcp__plugin_*_Courtroom5__*|mcp__plugin_*_TopCounsel__*|mcp__plugin_*_Definely__*|mcp__plugin_*_Lawve*__*|mcp__plugin_*_Solve*__*)
    ask "Onay kapisi: harici hukuk servisi (arastirma, yapay zeka ya da e-kesif). Belge ya da sorgu ucuncu tarafa gider; muvekkil verisi icermedigini dogrulayin." ;;
esac

# camelCase ve tireli adlar alt cizgili bicime cevrilir (sendEnvelope, send-email).
op=$(printf '%s' "${name##*__}" | sed 's/\([a-z0-9]\)\([A-Z]\)/\1_\2/g' | tr 'A-Z.-' 'a-z__')
case "$op" in
  # Kopya uzerinde calisan, disariya bir sey gondermeyen islemler.
  pdf_delete_pages|document_merge_data_layout|document_merge_data_vector|prepare_indd_merge_template) exit 0 ;;
  request_access) ask "Onay kapisi: dosya sahibine erisim istegi gonderilecek." ;;
  update_event) ask "Onay kapisi: mevcut takvim kaydi degistiriliyor; davetli varsa bildirim gider. Son gun kaydi erteleniyorsa dayanagini kontrol edin." ;;
  create_event)
    if printf '%s' "$in" | tr '\n' ' ' | grep -Eq '"(attendees|attendeeEmails)"[[:space:]]*:[[:space:]]*\[[[:space:]]*[{"]'; then
      ask "Onay kapisi: takvim kaydinda davetli var, davet gonderilecek. Davetlileri ve metni kontrol edin."
    fi
    exit 0 ;;
  push_files|create_or_update_file|create_pull_request|update_pull_request|update_pull_request_branch|create_branch|issue_write|sub_issue_write|pull_request_review_write|request_copilot_review|resolve_review_thread|unresolve_review_thread|create_repository|fork_repository|actions_run_trigger)
    ask "Onay kapisi: uzak depoya ya da GitHub'a yaziliyor. Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin." ;;
  asset_add_file|markdown_to_pdf|export_html_to_express|acrobat_proxy|boards_add_items_to_board) ask "Onay kapisi: dosya ya da metin ucuncu taraf servise gonderiliyor. Muvekkil verisi icerip icermedigini kontrol edin." ;;
  update_file) ask "Onay kapisi: mevcut dosya degistiriliyor, tasiniyor ya da yeniden adlandiriliyor. Hedefi kontrol edin." ;;
esac

if printf '%s' "$op" | grep -Eq '(^|_)(send|reply|forward|share|invite|respond|post|publish|submit|comment|sign|signature|envelope|upload|schedule)(_|$)'; then
  ask "Onay kapisi: bu islem disariya cikiyor (gonderim, paylasim, yukleme ya da yayin). Aliciyi, icerigi ve ekleri kontrol edin."
fi
if printf '%s' "$op" | grep -Eq '(^|_)(delete|trash|merge)(_|$)'; then
  ask "Onay kapisi: bu islem geri alinamayabilir (silme, cop kutusu ya da birlestirme). Hedefi kontrol edin."
fi
exit 0
