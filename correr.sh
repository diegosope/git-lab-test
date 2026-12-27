# Runs the sample commands in order and prints what each one answers.
# Usage: SHELL correr.sh VARIANT
V=$1; AQUI=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$RUNNER_TEMP_U/home-$V"; export HOME="$RUNNER_TEMP_U/home-$V"; cd "$HOME"
unset GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL
export LANGUAGE=en GIT_PAGER=cat GIT_EDITOR=true GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=log.decorate GIT_CONFIG_VALUE_0=short
case $V in win-ok|win-notepad) git config --global core.autocrlf input;; esac
case $(uname) in Darwin) ls(){ command ls -C "$@"; };; *) ls(){ command ls -C -T 0 "$@"; };; esac
reloj(){ export GIT_AUTHOR_DATE="$1 +0100" GIT_COMMITTER_DATE="$1 +0100"; }
S(){ reloj $2; echo "@@PASO $1"; eval "$4" 2>&1; echo "@@FIN $?"; }
H(){ S "$@"; }
K(){ reloj $2; echo "@@PASO $1"; printf '%s\n' "$3" | tr ' ' '\n' > "$HOME/.teclas"; eval "$4" < "$HOME/.teclas" 2>&1; echo "@@FIN $?"; }
F(){ if [ "$V" = win-notepad ]; then sed 's/$/\r/' > "$2"; else cat > "$2"; fi; }
# Keys are created with the real programs; github.com is a local stand-in, because no account can be used here.
export GHSRV="$HOME/.ghsrv"; mkdir -p "$GHSRV/maya-example" "$HOME/.ghbin"; : > "$GHSRV/keys"; cp "$AQUI"/ghbin/* "$HOME/.ghbin/"; chmod +x "$HOME"/.ghbin/*
export REAL_KEYGEN=$(command -v ssh-keygen) REAL_ADD=$(command -v ssh-add) PATH="$HOME/.ghbin:$PATH"
printf '#!/bin/sh\necho a long pass phrase\n' > "$HOME/.ask"; chmod +x "$HOME/.ask"; export SSH_ASKPASS="$HOME/.ask" SSH_ASKPASS_REQUIRE=force DISPLAY=x
C(){ reloj $2; echo "@@PASO $1"; eval "$4" 2>&1 < /dev/null; echo "@@FIN $?"; }
{ . "$AQUI/pasos.sh"; } > "$RUNNER_TEMP_U/$V.txt" 2>&1
echo "@@SISTEMA $V $(uname -s) $(git --version)"
echo "@@INICIO $V"; gzip -c "$RUNNER_TEMP_U/$V.txt" | base64 | tr -d '\r\n' | fold -w 3000; echo; echo "@@TERMINA $V"
