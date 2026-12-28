# Tries the history cleaner, signatures and hooks. Fake values only.
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
case $(uname) in Darwin) W=;; *) W=1;; esac
if [ $W ]; then
 t winget --version
 t "type -a python python3 py pip"
 echo "== path without the preinstalled Python"
 export PATH=$(echo "$PATH" | tr ':' '\n' | grep -v -i python | paste -sd:)
 t "type -a python python3 py"
 t git filter-repo --version
 t "winget install -e --id Python.Python.3.14 --accept-source-agreements --accept-package-agreements --disable-interactivity | tail -5"
 t "ls /c/Users/runneradmin/AppData/Local/Programs/Python /c/Users/runneradmin/AppData/Local/Python /c/Users/runneradmin/AppData/Local/Python/bin"
 t "powershell -Command \"[Environment]::GetEnvironmentVariable('Path','User'); [Environment]::GetEnvironmentVariable('Path','Machine')\" | tr ';' '\n' | grep -i -E 'python|WindowsApps'"
 for d in $(powershell -Command "[Environment]::GetEnvironmentVariable('Path','User')" | tr -d '\r' | tr ';' '\n' | grep -i -E 'python' | tr '\\' '/' ); do export PATH="$(cygpath -u "$d"):$PATH"; done
 [ -x "$(command -v python)" ] || for d in /c/Users/runneradmin/AppData/Local/Programs/Python/Python3*; do export PATH="$d:$d/Scripts:$PATH"; done
 t "type -a python python3 py"
 t python --version
 t "python -m pip install git-filter-repo | tail -3"
 P=python
else
 t "type -a python3 brew"; t "brew install git-filter-repo 2>&1 | tail -4"; P=python3
fi
t git filter-repo --version
t $P -m git_filter_repo --version
export HOME="$PWD/h"; mkdir -p h; cd h; git config --global user.name "Maya Torres"; git config --global user.email maya@example.com; git config --global init.defaultBranch main; git config --global core.autocrlf input
git init -q a; cd a; echo a > a; git add .; git commit -qm A; echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env; git add .; git commit -qm B; git rm -q .env; git commit -qm C; cd ..
echo "FAKE-TOKEN-DO-NOT-USE-0000==>REMOVED" > secrets.txt; printf 'FAKE-TOKEN-DO-NOT-USE-0000==>REMOVED\r\n' > crlf.txt
git clone -q --bare a s.git
for m in "git filter-repo" "$P -m git_filter_repo"; do for f in secrets.txt crlf.txt; do rm -rf c; git clone -q s.git c; cd c; t "$m --sensitive-data-removal --replace-text ../$f | tail -30"; t git log --oneline -S FAKE-TOKEN; t "git log -1 -p --format=%s HEAD~1 | cat -A"; cd ..; done; done
rm -rf c; git clone -q s.git c; cd c; t "$P -m git_filter_repo --invert-paths --path .env"; t git log --oneline; cd ..
echo "== hooks"; cd a
printf '#!/bin/sh\necho checked\nexit 1\n' > .git/hooks/pre-commit; t git commit -q --allow-empty -m noexec; chmod +x .git/hooks/pre-commit; t git commit -q --allow-empty -m exec
printf '#!/bin/sh\r\necho checked\r\nexit 1\r\n' > .git/hooks/pre-commit; t git commit -q --allow-empty -m crlf; rm .git/hooks/pre-commit
echo "== signing"; mkdir -p ~/.ssh; ssh-keygen -q -t ed25519 -C laptop -N "a long pass phrase" -f ~/.ssh/id_ed25519
t git config gpg.format ssh; t "git config user.signingkey ~/.ssh/id_ed25519.pub"; t git config user.signingkey
eval "$(ssh-agent -s)"; printf '#!/bin/sh\necho a long pass phrase\n' > ~/ask; chmod +x ~/ask; SSH_ASKPASS=~/ask SSH_ASKPASS_REQUIRE=force DISPLAY=x ssh-add ~/.ssh/id_ed25519 </dev/null
t git commit -q -S --allow-empty -m Signed
echo "maya@example.com $(cat ~/.ssh/id_ed25519.pub)" > ~/.ssh/allowed_signers; git config gpg.ssh.allowedSignersFile ~/.ssh/allowed_signers
t "git log -2 --format='%G? %GS %s'"; t git verify-commit HEAD
printf 'API_TOKEN=FAKE-TOKEN\r\n' > .env; t "git add .env; git diff --cached -U0 | grep -i -E '^[+].*(token|password|secret)[a-z_]* *[=:] *[^ ]{8,}'"
