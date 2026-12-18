
# Fork patch: load the AppArmor profile `openbot` at every start of the app.
# Without it Docker refuses to start the container (apparmor=openbot is set in the compose).
PARSER="$(command -v apparmor_parser || command -v /usr/sbin/apparmor_parser || true)"
[[ -n "$PARSER" ]] || { echo 'OpenBot: apparmor_parser not found' >&2; exit 1; }
"$PARSER" -r -T -K "${APP_DATA_DIR}/hooks/openbot.apparmor"
grep -Fxq 'openbot (enforce)' /sys/kernel/security/apparmor/profiles || {
  echo 'OpenBot: AppArmor profile openbot is not loaded in enforce mode' >&2
  exit 1
}
