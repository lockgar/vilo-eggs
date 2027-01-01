#!/bin/sh
set -eu
umask 077
cd /home/container
[ "$(id -u)" != 0 ] && [ -w . ] || exit 1
[ "$SERVER_PORT" -gt 1023 ] && [ "$SERVER_PORT" -lt 65536 ] || exit 1
export TMPDIR="$HOME/tmp"
mkdir -p "$TMPDIR"
ready() {
  (while ! curl -fsS --max-time 3 "http://127.0.0.1:$SERVER_PORT$1" >/dev/null 2>&1; do sleep 2; done; echo "ViLo ready") &
}
ready /_stcore/health
if [ ! -f app.py ]; then echo 'import streamlit as st
st.title("ViLo • Streamlit")
st.line_chart([2, 4, 3, 5])' >app.py; fi
exec streamlit run app.py --server.address=0.0.0.0 --server.port="$SERVER_PORT" --server.headless=true --browser.gatherUsageStats=false
