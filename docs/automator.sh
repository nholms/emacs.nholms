EMACS="/opt/homebrew/bin/emacs"
CLIENT="/opt/homebrew/bin/emacsclient"
PROFILE="$HOME/.config/emacs.nholms"
SERVER="nholms"

# Start only if its daemon isn't already reachable.
if ! "$CLIENT" -s "$SERVER" -e 't' >/dev/null 2>&1; then
    "$EMACS" --init-directory="$PROFILE" --daemon="$SERVER" || exit 1
fi

# Open a new GUI frame and request keyboard focus.
exec "$CLIENT" -s "$SERVER" -c -n \
    -e '(select-frame-set-input-focus (selected-frame))'
