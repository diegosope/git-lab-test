# Rehearses the sample repository, the settings and the clean-up. Fake values only.
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
Z="$PWD/sample.zip"; mkdir -p ~/rehearsal; cd ~/rehearsal
case $(uname) in Darwin) unzip -q "$Z";; *) powershell -Command "Expand-Archive -Path '$(cygpath -w "$Z")' -DestinationPath '$(cygpath -w "$PWD")'";; esac
cp ~/.gitconfig ~/.gitconfig.bak 2>/dev/null; git config --global user.name Real; git config --global user.email real@home.example; t "git config --global --list > ~/before.txt"
cd city-tours; t pwd; t git status -sb; t "git log --oneline | head -3"; t git firmas; t git config user.email
printf '\nsample pass\nsample pass\n' > /dev/null
t "printf 'sample pass\nsample pass\n' | ssh-keygen -t ed25519 -C city-tours-test -f ~/.ssh/city_tours_test"
t "ls ~/.ssh | grep city"
printf '#!/bin/sh\ncase "$1" in *continue*) echo yes;; *) echo sample pass;; esac\n' > ~/ask.sh; chmod +x ~/ask.sh; export SSH_ASKPASS=~/ask.sh SSH_ASKPASS_REQUIRE=force DISPLAY=x
t git hola; t git hola443; t "ls ~/.ssh | grep city"
t 'eval "$(ssh-agent -s)"'; t 'ssh-add ~/.ssh/city_tours_test'; t "ssh-keygen -lf ~/.ssh/city_tours_test.pub"
t git remote add origin git@github.com:maya-example/city-tours.git; t git push -u origin main
t git add README.md; t 'git commit -q -m "Add a README"'; t git firmas
git init -q --bare ../b.git; t git push ../b.git main
t 'git -c user.email=real@home.example commit -q --allow-empty -m x'; t git push ../b.git main; t git --git-dir=../b.git log --oneline -1
t git remote set-url origin https://github.com/maya-example/city-tours.git; t git credential-manager github list; t git credential-manager github logout nobody-here
t "git config --global --list | diff ~/before.txt - && echo same"
t "rm ~/.ssh/city_tours_test ~/.ssh/city_tours_test.pub ~/.ssh/city_tours_hosts"; t "ls ~/.ssh"
cd ~; mkdir -p git-lab
t 'git config --file ~/git-lab/.me user.name "Maya Torres"'; t 'git config --file ~/git-lab/.me user.email "maya@example.com"'
eval 'git config --global includeIf."gitdir:~/git-lab/".path \
~/git-lab/.me'
git init -q git-lab/r; git init -q out; t git -C git-lab/r config user.email; t git -C out config user.email
t 'git config --global --unset includeIf."gitdir:~/git-lab/".path'; t git -C git-lab/r config user.email
case $(uname) in Darwin) t "/usr/bin/ssh-add --apple-load-keychain"; ;; esac
t git clone -q https://github.com/octocat/Hello-World.git hw; t ls hw
[ -f ~/.gitconfig.bak ] && mv ~/.gitconfig.bak ~/.gitconfig; true
