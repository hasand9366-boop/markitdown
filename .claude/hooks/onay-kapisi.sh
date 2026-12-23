#!/bin/sh
# PreToolUse kancasi: avukat adina disariya giden ya da geri alinamayan islemlerde acik onay ister.
# Karar vermez, yalnizca onay penceresini zorunlu kilar. Arac adina ve komut metnine bakar; her yolu
# yakalayamaz. Yakalamadigi yerde onayi istemek CLAUDE.md kurallarina gore asistanin isidir.
# Sormadiklari (avukatin 22.12.2026 talimati): takvim kaydi yazma ve duzeltme, kendi bagladigi Drive ve
# belge araclarinda dosya olusturma ve guncelleme, oturum ici hatirlatma, yalnizca beklenen dosyalari
# iceren git push.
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

# Depoda bulunmasi beklenen yol mu? 0: beklenen, 1: beklenmeyen (muvekkil belgesi olabilir).
beklenen() {
  case "$1" in
    \"*|*\"*) return 1 ;;
  esac
  k=$(printf '%s' "$1" | tr 'A-Z' 'a-z')
  case "$k" in
    packages/*/tests/*) return 0 ;;
  esac
  case "$k" in
    *.docx|*.doc|*.pdf|*.udf|*.odt|*.rtf|*.eml|*.msg|*.xlsx|*.xls|*.pptx|*.ppt|*.zip|*.rar|*.7z|*.jpg|*.jpeg|*.png|*.tif|*.tiff|*.heic) return 1 ;;
  esac
  case "$1" in
    packages/*|.claude/*|.github/*|.devcontainer/*) return 0 ;;
    CLAUDE.md|README.md|.gitignore|.gitattributes|.dockerignore|.pre-commit-config.yaml|Dockerfile|LICENSE|SECURITY.md|SUPPORT.md|CODE_OF_CONDUCT.md) return 0 ;;
  esac
  return 1
}

# $1 icindeki $2 dizgisinin butun gecislerini (duz metin olarak) bosluga cevirir; sonuc $out.
sil() {
  out=$1
  while :; do
    case "$out" in
      *"$2"*) out="${out%%"$2"*} ${out#*"$2"}" ;;
      *) break ;;
    esac
  done
}

# git push denetimi. 0: yalnizca beklenen dosyalar gidiyor (sorma); 1: beklenmeyen dosya var ($PUSH_BAD);
# 2: neyin gidecegi belirlenemedi (genel soru).
push_check() {
  root=${CLAUDE_PROJECT_DIR:-}
  [ -n "$root" ] || return 2
  git -C "$root" rev-parse --git-dir >/dev/null 2>&1 || return 2
  [ "$(git -C "$root" remote 2>/dev/null | wc -l)" -eq 1 ] || return 2
  # Zorlamali gonderim ve uzak dal silme her zaman sorulur.
  if printf '%s' "$flat" | grep -Eq '[[:space:]](--force[^[:space:]]*|-f|--delete|-d|--mirror|--prune|\+[^[:space:]]+|:[^[:space:]]+)([[:space:]\\"]|$)'; then
    return 2
  fi
  # Komut baska bir dizine ya da depoya gidiyorsa hangi deponun gonderildigi bilinemez.
  sil "$flat" "cd $root &&"; sil "$out" "cd \\\"$root\\\" &&"; sil "$out" "cd '$root' &&"; sil "$out" "cd $root;"
  if printf '%s' "$out" | grep -Eq '(^|[^[:alnum:]_./-])(cd|pushd)([[:space:]]|$)|[[:space:]](-C|--git-dir|--work-tree)([[:space:]=]|$)'; then
    return 2
  fi
  files=$(git -C "$root" -c core.quotepath=off log --branches --not --remotes --name-only --pretty=format: 2>/dev/null) || return 2
  # Ayni komut once ekleyip kaydediyorsa calisma alanindaki dosyalar da gidecektir.
  if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]]+-[^[:space:]]+)*[[:space:]]+(add|commit|stage)([^[:alnum:]_-]|$)'; then
    st=$(git -C "$root" -c core.quotepath=off status --porcelain --untracked-files=all 2>/dev/null) || return 2
    files="$files
$(printf '%s\n' "$st" | sed 's/^...//; s/.* -> //')"
  fi
  bad=; n=0
  set -f
  IFS='
'
  for f in $files; do
    [ -n "$f" ] || continue
    beklenen "$f" && continue
    n=$((n+1))
    [ "$n" -le 5 ] && bad="$bad${bad:+, }$f"
  done
  unset IFS
  set +f
  [ "$n" -eq 0 ] && return 0
  [ "$n" -gt 5 ] && bad="$bad ve $((n-5)) dosya daha"
  PUSH_BAD=$(printf '%s' "$bad" | tr -d '\000-\037"\\')
  return 1
}

case "$name" in
  Bash|Monitor)
    # Kacisli ters egik cizgi isaretlenir; satir devami (\ + satir sonu) bosluga, diger satir sonlari
    # " ; " ayiricisina, sekme bosluga cevrilir. Boylece cok satirli komutta bir satir digerine tasmaz.
    flat=$(printf '%s' "$in" | sed 's/\\\\/@BS@/g; s/@BS@\\[nr]/ /g; s/\\[nr]/ ; /g; s/\\t/ /g')
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]]+-[^[:space:]]+([[:space:]]+(\\"[^"]*\\"|[^-[:space:]][^[:space:]]*))?)*[[:space:]]+((subtree|lfs)[[:space:]]+push|send-email|send-pack)([^[:alnum:]_-]|$)'; then
      ask "Onay kapisi: uzak depoya gonderim ya da git ile e-posta. Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin."
    fi
    if printf '%s' "$flat" | grep -Eq '(^|[^[:alnum:]_-])git([[:space:]]+-[^[:space:]]+([[:space:]]+(\\"[^"]*\\"|[^-[:space:]][^[:space:]]*))?)*[[:space:]]+push([^[:alnum:]_-]|$)'; then
      push_check
      case $? in
        0) ;;
        1) ask "Onay kapisi: depoya gonderilecekler arasinda beklenmeyen dosya var: $PUSH_BAD. Depo herkese acik; muvekkil belgesi ise onaylamayin." ;;
        *) ask "Onay kapisi: uzak depoya gonderim (git push); hangi dosyalarin gidecegi belirlenemedi. Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin." ;;
      esac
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
  mcp__*) ;;
  *) exit 0 ;;
esac

case "$name" in
  mcp__claude-code-remote__create_trigger|mcp__claude-code-remote__update_trigger)
    ask "Onay kapisi: zamanlanmis gorev kuruluyor ya da degistiriliyor; ileride kendiliginden calisir." ;;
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
  create_event|update_event)
    # Takvim kaydi yazmak ve duzeltmek sorulmaz; yalnizca baskasina davet gidiyorsa sorulur.
    if printf '%s' "$in" | tr '\n' ' ' | grep -Eq '"(attendees|attendeeEmails|addedAttendees|addedAttendeeEmails)"[[:space:]]*:[[:space:]]*\[[[:space:]]*[{"]'; then
      ask "Onay kapisi: takvim kaydinda davetli var, davet gonderilecek. Davetlileri ve metni kontrol edin."
    fi
    exit 0 ;;
  push_files|create_or_update_file|create_pull_request|update_pull_request|update_pull_request_branch|create_branch|issue_write|sub_issue_write|pull_request_review_write|request_copilot_review|resolve_review_thread|unresolve_review_thread|create_repository|fork_repository|actions_run_trigger)
    ask "Onay kapisi: uzak depoya ya da GitHub'a yaziliyor. Depo herkese aciksa bu bir yayindir; icerikte muvekkil verisi olmadigini dogrulayin." ;;
esac

if printf '%s' "$op" | grep -Eq '(^|_)(send|reply|forward|share|invite|respond|post|publish|submit|comment|sign|signature|envelope)(_|$)'; then
  ask "Onay kapisi: bu islem disariya cikiyor (gonderim, paylasim ya da yayin). Aliciyi, icerigi ve ekleri kontrol edin."
fi
if printf '%s' "$op" | grep -Eq '(^|_)(delete|trash|merge)(_|$)'; then
  ask "Onay kapisi: bu islem geri alinamayabilir (silme, cop kutusu ya da birlestirme). Hedefi kontrol edin."
fi
exit 0
