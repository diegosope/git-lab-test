# Which versions does each system install, and does the history cleaner work? Fake values only.
for i in ubuntu:22.04 ubuntu:24.04 ubuntu:26.04 debian:12 debian:13; do
 echo "=== $i"; docker run --rm $i bash -c 'apt-get -qq update >/dev/null 2>&1; for p in git git-filter-repo pipx python3; do echo "$p $(apt-cache policy $p | sed -n "s/ *Candidate: //p")"; done'
done
for i in fedora:latest fedora:42 fedora:43 fedora:44; do echo "=== $i"; docker run --rm $i bash -c '. /etc/os-release; echo $PRETTY_NAME; for p in git git-filter-repo pipx; do dnf -q info --available $p 2>/dev/null | grep -E "^(Name|Version)" | paste -s | sort -u; done'; done
