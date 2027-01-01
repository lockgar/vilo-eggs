path=/
args+=(-e SERVICE_PASSWORD="$(openssl rand -hex 32)")
args+=(-e ADMIN_EMAIL=admin@vilotech.hu)
