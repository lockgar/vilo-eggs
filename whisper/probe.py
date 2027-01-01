import socket,os,json
with socket.create_connection(("127.0.0.1",int(os.environ["SERVER_PORT"])),5) as s:
 s.sendall(b'{"type":"describe"}\n')
 assert json.loads(s.makefile("rb").readline())["type"]=="info"
