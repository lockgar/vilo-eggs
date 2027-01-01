path=/readyz
args+=(-e SERVICE_PASSWORD="$(openssl rand -hex 32)")
