# Checks SSH, key and credential helper behaviour. No secrets.
export HOME="$PWD/h"; mkdir -p "$HOME"; cd "$HOME"
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
t git --version; t ssh -V; t which ssh ssh-keygen
t "printf '\nsample pass\nsample pass\n' | ssh-keygen -t ed25519 -C laptop"
t ls -la '~/.ssh'
t cat '~/.ssh/id_ed25519.pub'
t "printf '\nn\n' | ssh-keygen -t ed25519 -C laptop"
t 'eval "$(ssh-agent -s)"'
printf '#!/bin/sh\necho sample pass\n' > ask.sh; chmod +x ask.sh
t 'SSH_ASKPASS=$PWD/ask.sh SSH_ASKPASS_REQUIRE=force DISPLAY=x ssh-add'
t ssh-add -l
t 'ssh-keyscan -t ed25519 github.com 2>/dev/null | ssh-keygen -lf -'
t 'ssh-keyscan -p 443 -t ed25519 ssh.github.com 2>/dev/null | ssh-keygen -lf -'
t 'ssh -T git@github.com </dev/null'
t 'ssh -o StrictHostKeyChecking=accept-new -T git@github.com'
t 'ssh -o StrictHostKeyChecking=accept-new -T -p 443 git@ssh.github.com'
printf 'Host github.com\n    Hostname ssh.github.com\n    Port 443\n    User git\n' > ~/.ssh/config
t "ssh -G github.com | grep -E '^(hostname|port|user) '"
t 'ssh -T git@github.com'
rm "$HOME/.ssh/config"
t git config --global user.name x; t git config --global user.email real@home.example
mkdir -p git-lab
t "git config --file ~/git-lab/practice.gitconfig user.email maya@example.com"
t "git config --global includeIf.gitdir:~/git-lab/.path ~/git-lab/practice.gitconfig"
t git config --global --list
t git init -q git-lab/r1; t git -C git-lab/r1 config user.email
t git init -q other; t git -C other config user.email
cd git-lab/r1; echo a > a; git add a; git commit -qm a
t git remote add origin git@github.com:maya-example/city-tours.git
t git push -u origin main
t git push -u origin master
t git config --show-origin --get-all credential.helper
t git credential-manager --version
t git credential-manager github --help
t git credential-manager github logout --help
t git config credential.namespace city-tours-test
t git credential-manager github list
t 'GCM_INTERACTIVE=never GIT_TERMINAL_PROMPT=0 git ls-remote https://github.com/maya-example/city-tours.git'
t 'GCM_INTERACTIVE=never GIT_TERMINAL_PROMPT=0 git push https://github.com/octocat/Hello-World.git HEAD:refs/heads/zz-none --dry-run'
t git update-git-for-windows --help
