# Error messages for a wrong password over HTTPS, and first contact over SSH. Fake values only.
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
export GIT_TERMINAL_PROMPT=0 GCM_INTERACTIVE=never
git init -q -b main r; cd r; git config user.name M; git config user.email m@example.com; echo a > a; git add a; git commit -qm a
t "git -c credential.helper= push https://example-user:not-a-password@github.com/maya-example/city-tours.git main"
t "git -c credential.helper= ls-remote https://github.com/maya-example/city-tours.git"
rm -f ~/.ssh/known_hosts
case $(uname) in Darwin) t "script -q /dev/null ssh -T git@github.com < /dev/null";; esac
t "ssh -o StrictHostKeyChecking=accept-new -o ConnectTimeout=8 -p 2222 -T git@github.com"
t "type clip pbcopy"
t "git credential-manager github login --help"
t "ls /usr/bin/sshd /usr/sbin/sshd"
