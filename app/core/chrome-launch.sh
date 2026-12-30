#!/bin/sh
# Chrome outlives the launch driver; its output must not point at that driver's pipes.
if [ -n "${BROWSER_SESSION_AUTOHEALER_CPU_GUARD:-}" ]; then
    test -r "$BROWSER_SESSION_AUTOHEALER_CPU_GUARD" || exit 1
    export LD_PRELOAD="$BROWSER_SESSION_AUTOHEALER_CPU_GUARD${LD_PRELOAD:+:$LD_PRELOAD}"
fi
exec "$BROWSER_SESSION_AUTOHEALER_CHROME_BINARY" "$@" >>"$BROWSER_SESSION_AUTOHEALER_CHROME_LOG" 2>&1
