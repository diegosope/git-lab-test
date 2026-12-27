# What happens to a script with each line ending option
B=$(cygpath -u "$RUNNER_TEMP" 2>/dev/null || echo "$RUNNER_TEMP")/crlf; mkdir -p "$B"; export HOME="$B" LC_ALL=C; cd "$B"
git config --global user.name "Maya Torres"; git config --global user.email maya@example.com; git config --global init.defaultBranch main
git init -q --bare server.git; git -c core.autocrlf=input clone -q server.git src 2>/dev/null; cd src; git symbolic-ref HEAD refs/heads/main
printf '#!/bin/sh\nfor f in a b; do\n  echo "tour $f"\ndone\nif [ "$1" = x ]; then\n  echo yes\nfi\n' > check.sh; printf 'one\ntwo\n' > menu.txt; git add .; git update-index --chmod=+x check.sh; git commit -qm Add; git push -q origin main; cd ..
for v in true input false; do git -c core.autocrlf=$v clone -q server.git "c-$v" -c core.autocrlf=$v; echo "== $v: CR in file: $(tr -cd '\r' < c-$v/check.sh | wc -c)  in history: $(git -C c-$v cat-file -p HEAD:check.sh | tr -cd '\r' | wc -c)"
 (cd c-$v; ./check.sh; echo "./ rc=$?"; sh check.sh; echo "sh rc=$?"; bash check.sh x; echo "bash rc=$?"); mkdir -p "$B/out"; cp c-$v/check.sh "$B/out/check-$v.sh"; done
cd c-true; printf 'one\r\ntwo\r\nthree\r\n' > menu.txt; git add menu.txt; git commit -qm Edit; echo "true, new commit, CR in history: $(git cat-file -p HEAD:menu.txt | tr -cd '\r' | wc -c)"
cd ../c-false; printf 'one\r\ntwo\r\nthree\r\n' > menu.txt; git add menu.txt; git commit -qm Edit; echo "false, new commit, CR in history: $(git cat-file -p HEAD:menu.txt | tr -cd '\r' | wc -c)"
