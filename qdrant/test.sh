path=/readyz
args+=(-e QDRANT__SERVICE__API_KEY="$(openssl rand -hex 32)")
