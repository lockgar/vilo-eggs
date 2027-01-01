path=/healthz
args+=(-e PASSWORD="$(openssl rand -hex 32)")
