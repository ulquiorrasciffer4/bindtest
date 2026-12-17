FROM alpine:3.20
WORKDIR /app
COPY . /ctx
COPY apps/probe/hello.txt /hello.txt
CMD ["sh","-c","echo hello=$(cat /hello.txt); echo ctx:; ls -A /ctx; for f in /probe/a.sh /probe/b.sh; do echo \"$f: $(stat -c '%F %a' $f)\"; cat $f 2>&1; done; tail -f /dev/null"]
