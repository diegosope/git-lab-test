S 0 1801469126 '' 'git --version'
S 1 1801469289 '' 'mkdir ~/git-lab'
S 2 1801469452 '' 'cd ~/git-lab'
S 3 1801469615 '' pwd
S 4 1801469778 '' 'git config --global user.name "Maya Torres"'
S 5 1801469941 '' 'git config --global user.email "maya@example.com"'
S 6 1801470104 '' 'git config --global init.defaultBranch main'
S 7 1801470267 '' 'git config --global init.defaultObjectFormat sha1'
S 8 1801470430 '' 'git config --global init.defaultRefStorageFormat files'
S 9 1801470593 '' 'git config --global --list'
S 10 1801470756 '' 'git init first-steps'
S 11 1801470919 '' 'cd first-steps'
S 12 1801471082 '' 'ls -a'
F 13 menu.txt <<'FIN'
Coffee  1.50
Tea     1.40
Toast   2.20
FIN
S 14 1801471408 '' 'git status --short'
S 15 1801471571 '' 'git add menu.txt'
S 16 1801471734 '' 'git commit -m "Add the menu"'
S 17 1801471897 '' 'git status'
S 18 1801472060 '' 'cd ~/git-lab/first-steps'
S 19 1801472223 '' 'rm menu.txt'
S 20 1801472386 '' ls
S 21 1801472549 '' 'git status --short'
S 22 1801472712 '' 'git restore menu.txt'
S 23 1801472875 '' 'cat menu.txt'
S 24 1801473038 '' 'git status --short'
F 25 faq.txt <<'FIN'
Dogs: welcome on the patio
Wifi: ask at the bar
FIN
S 26 1801473364 '' 'git add faq.txt'
S 27 1801473527 '' 'git commit -m "Add common questions"'
F 28 menu.txt <<'FIN'
Coffee  1.70
Tea     1.40
Toast   2.20
FIN
S 29 1801473853 '' 'git add menu.txt'
S 30 1801474016 '' 'git commit -m "Raise the coffee price"'
S 31 1801474179 '' 'git log --oneline'
S 32 1801474505 '' 'git show --stat 08e271a'
S 33 1801474831 '' 'git ls-tree --name-only 08e271a'
S 34 1801475157 '' 'git ls-tree --name-only 4422dff'
S 35 1801475483 '' 'git show 4422dff:menu.txt'
S 36 1801475646 '' 'cat menu.txt'
S 37 1801475972 '' 'git restore --source=4422dff menu.txt'
S 38 1801476135 '' 'cat menu.txt'
S 39 1801476298 '' 'git status --short'
S 40 1801476461 '' 'git restore menu.txt'
S 41 1801476624 '' 'cat menu.txt'
S 42 1801476787 '' 'cd ~/git-lab/first-steps'
S 43 1801476950 '' 'rm faq.txt'
S 44 1801477113 '' 'git add faq.txt'
S 45 1801477276 '' 'git commit -m "Remove common questions"'
S 46 1801477439 '' 'git restore faq.txt'
S 47 1801477602 '' 'git log --oneline'
S 48 1801477928 '' 'git restore --source=08e271a faq.txt'
S 49 1801478091 '' ls
S 50 1801478254 '' 'git add faq.txt'
S 51 1801478417 '' 'git commit -m "Bring back common questions"'
S 52 1801478580 '' 'cd ~/git-lab/first-steps'
S 53 1801478743 '' 'echo "Sell cakes on Sundays" > new.txt'
S 54 1801478906 '' 'rm new.txt'
S 55 1801479069 '' 'git restore new.txt'
S 56 1801479232 '' 'cd ~/git-lab'
S 57 1801479395 '' 'rm -rf first-steps'
S 58 1801479558 '' ls
S 59 1801479721 '' 'cd ~/git-lab'
S 60 1801479884 '' 'git init city-tours'
S 61 1801480047 '' 'cd city-tours'
S 62 1801480210 '' 'mkdir tours'
F 63 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 15
hours: 2
FIN
S 64 1801480536 '' 'git status --short'
S 65 1801480699 '' 'git add tours'
S 66 1801480862 '' 'git commit -m "Add the old town tour"'
F 67 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 3
FIN
S 68 1801481188 '' 'git add tours'
S 69 1801481351 '' 'git commit -m "Add the harbor tour"'
F 70 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 18
hours: 2
FIN
S 71 1801481677 '' 'git add tours'
S 72 1801481840 '' 'git commit -m "Raise the old town price"'
S 73 1801482003 '' 'git log --oneline'
S 74 1801482166 '' 'cd ~/git-lab/city-tours'
S 75 1801482329 '' 'rm -r tours'
S 76 1801482492 '' ls
S 77 1801482655 '' 'git status --short'
S 78 1801482818 '' 'git restore tours'
S 79 1801482981 '' 'ls tours'
S 80 1801483144 '' 'git status --short'
S 81 1801483307 '' 'cd ~/git-lab/city-tours'
S 82 1801483470 '' 'rm tours/harbor.txt'
S 83 1801483633 '' 'git add tours'
S 84 1801483796 '' 'git commit -m "Remove the harbor tour"'
S 85 1801483959 '' 'ls tours'
S 86 1801484122 '' 'git log --oneline -- tours/harbor.txt'
S 87 1801484448 '' 'git show 1222d5f:tours/harbor.txt'
S 88 1801484774 '' 'git restore --source=1222d5f tours/harbor.txt'
S 89 1801484937 '' 'git add tours'
S 90 1801485100 '' 'git commit -m "Bring back the harbor tour"'
S 91 1801485263 '' 'git status'
S 92 1801485426 '' 'git log --oneline'
S 93 1801485589 '' 'ls tours'
S 94 1801485752 '' 'cat tours/old-town.txt'
S 95 1801485915 '' 'mkdir -p ~/git-lab/ex6/photos'
S 96 1801486078 '' 'cd ~/git-lab/ex6'
S 97 1801486241 '' 'echo "Private" > diary.txt'
S 98 1801486404 '' 'git init -q .'
S 99 1801486567 '' 'cd photos'
S 100 1801486730 '' 'echo "Beach, July" > album.txt'
S 101 1801486893 '' 'git status --short'
S 102 1801487056 '' 'mkdir ~/git-lab/ex3'
S 103 1801487219 '' 'cd ~/git-lab/ex3'
S 104 1801487382 '' 'git init -q .'
S 105 1801487545 '' 'echo "Meeting on Monday" > notes.txt'
S 106 1801487708 '' 'git add notes.txt'
S 107 1801487871 '' 'git commit -q -m "Add the meeting day"'
S 108 1801488034 '' 'echo "Meeting on Thursday" > notes.txt'
S 109 1801488197 '' 'git add notes.txt'
S 110 1801488360 '' 'git commit -q -m "Move the meeting"'
S 111 1801488523 '' 'git log --oneline'
S 112 1801488849 '' 'git show 69f4154:notes.txt'
S 113 1801489012 '' 'cat notes.txt'
S 114 1801489175 '' 'cd ~/git-lab'
S 115 1801489338 '' 'rm -rf ex3'
S 116 1801489501 '' 'mkdir ~/git-lab/ex4'
S 117 1801489664 '' 'cd ~/git-lab/ex4'
S 118 1801489827 '' 'git init -q .'
S 119 1801489990 '' 'echo "Buy bread" > shopping.txt'
S 120 1801490153 '' 'echo "Call the bank" > calls.txt'
S 121 1801490316 '' 'git add .'
S 122 1801490479 '' 'git commit -q -m "Add two lists"'
S 123 1801490642 '' 'rm shopping.txt calls.txt'
S 124 1801490805 '' 'git status --short'
S 125 1801490968 '' 'git restore shopping.txt'
S 126 1801491131 '' 'git status --short'
S 127 1801491294 '' 'git add calls.txt'
S 128 1801491457 '' 'git commit -m "Remove the calls list"'
S 129 1801491620 '' ls
S 130 1801491783 '' 'git status --short'
S 131 1801491946 '' 'cd ~/git-lab'
S 132 1801492109 '' 'rm -rf ex4'
S 133 1801492272 '' 'mkdir ~/git-lab/ex5'
S 134 1801492435 '' 'cd ~/git-lab/ex5'
S 135 1801492598 '' 'git init -q .'
S 136 1801492761 '' 'git config user.email "maya@work.example"'
S 137 1801492924 '' 'git config user.email'
S 138 1801493087 '' 'git config --show-origin user.email'
S 139 1801493250 '' 'git config --show-origin user.name'
S 140 1801493413 '' 'echo "Report" > report.txt'
S 141 1801493576 '' 'git add report.txt'
S 142 1801493739 '' 'git commit -q -m "Add the report"'
S 143 1801493902 '' 'git log --format="%an <%ae>"'
S 144 1801494065 '' 'cd ~/git-lab'
S 145 1801494228 '' 'git config user.email'
S 146 1801494391 '' 'rm -rf ex5'
S 147 1801494554 '' 'cd ~/git-lab/ex6/photos'
S 148 1801494717 '' 'git rev-parse --show-toplevel'
S 149 1801494880 '' 'git log --oneline'
S 150 1801495043 '' 'ls -a ..'
S 151 1801495206 '' 'cd ~/git-lab/ex6/photos'
S 152 1801495369 '' pwd
S 153 1801495532 '' 'rm -rf ../.git'
S 154 1801495695 '' 'git init -q .'
S 155 1801495858 '' 'git rev-parse --show-toplevel'
S 156 1801496021 '' 'git status --short'
S 157 1801496184 '' 'git add album.txt'
S 158 1801496347 '' 'git commit -m "Add the album"'
S 159 1801496673 '' 'git ls-tree --name-only b2b5ee6'
S 160 1801496836 '' 'ls ..'
S 161 1801496999 '' 'cd ~/git-lab'
S 162 1801497162 '' 'rm -rf ex6'
S 163 1801497325 '' ls
S 164 1801497488 '' 'cd ~/git-lab'
S 165 1801497651 '' 'cp -r city-tours daily'
S 166 1801497814 '' 'cd daily'
S 167 1801497977 '' 'git log --oneline -1'
S 168 1801498140 '' 'git status'
F 169 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 19
hours: 2
FIN
F 170 tours/river.txt <<'FIN'
title: River Cruise
price: 25
hours: 1
FIN
S 171 1801498629 '' 'git add tours/old-town.txt'
S 172 1801498792 '' 'git status'
F 173 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 2
FIN
S 174 1801499118 '' 'git status --short'
S 175 1801499281 '' 'git diff'
S 176 1801499444 '' 'git diff --staged'
S 177 1801499607 '' 'git commit -m "Raise the old town price to 19"'
S 178 1801499770 '' 'git status --short'
S 179 1801499933 '' 'git add tours/harbor.txt'
F 180 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 21
hours: 2
FIN
S 181 1801500259 '' 'git status --short'
S 182 1801500422 '' 'git commit -m "Shorten the harbor tour"'
S 183 1801500585 '' 'git status --short'
S 184 1801500748 '' 'git show HEAD:tours/harbor.txt'
S 185 1801500911 '' 'git add tours/harbor.txt'
S 186 1801501074 '' 'git commit -m "Raise the harbor price to 21"'
S 187 1801501237 '' 'echo "Ask Leo about the bridge" > todo.txt'
S 188 1801501400 '' 'git add .'
S 189 1801501563 '' 'git status --short'
S 190 1801501726 '' 'git restore --staged todo.txt'
S 191 1801501889 '' 'git status --short'
S 192 1801502052 '' 'git commit -m "Add the river cruise"'
F 193 welcome.txt <<'FIN'
Welcome to City Tours

Before the tour
  Meet at the main square.
  Look for the orange umbrella.

During the tour
  Stay with the group.
  Photos are welcome.

After the tour
  Ask your guide where to eat.
FIN
S 194 1801502378 '' 'git add welcome.txt'
S 195 1801502541 '' 'git commit -m "Add the welcome sheet"'
F 196 welcome.txt <<'FIN'
Welcome to City Tours

Before the tour
  Meet at the old fountain.
  Look for the orange umbrella.

During the tour
  Stay with the group.
  Photos are welcome.

After the tour
  Ask your guide where to eat.
  Tips are never expected.
FIN
K 197 1801502867 'y n' 'git add -p welcome.txt'
S 198 1801503030 '' 'git status --short'
S 199 1801503193 '' 'git diff --staged --stat'
S 200 1801503356 '' 'git commit -m "Move the meeting point to the fountain"'
S 201 1801503519 '' 'git add welcome.txt'
S 202 1801503682 '' 'git commit -m "Say that tips are not expected"'
S 203 1801503845 '' 'git mv tours/river.txt tours/river-cruise.txt'
S 204 1801504008 '' 'git status --short'
S 205 1801504171 '' 'git commit -m "Rename the river cruise file"'
S 206 1801504334 '' 'echo "  Bring water in summer." >> welcome.txt'
S 207 1801504497 '' 'git add welcome.txt'
S 208 1801504660 '' 'git commit -m "Ask guests to bring water in summer" \
    -m "Two guests felt sick on the July tours."'
S 209 1801504823 '' 'git log -1'
S 210 1801504986 '' 'mkdir drafts'
S 211 1801505149 '' 'echo "Castle, maybe in May" > drafts/castle.txt'
S 212 1801505312 '' 'git status --short'
F 213 .gitignore <<'FIN'
# Personal notes
todo.txt

# Unfinished tours
drafts/

# Files created by the operating system
.DS_Store
Thumbs.db
FIN
S 214 1801505638 '' 'git status --short'
S 215 1801505801 '' 'git add .gitignore'
S 216 1801505964 '' 'git commit -m "Ignore drafts and personal files"'
S 217 1801506127 '' 'git check-ignore -v todo.txt drafts/castle.txt'
S 218 1801506290 '' 'git log --oneline -3'
S 219 1801506453 '' 'git log --oneline --stat -2'
S 220 1801506616 '' 'git log --oneline -p -1 -- tours/harbor.txt'
S 221 1801506779 '' 'git log --oneline -3'
S 222 1801506942 '' 'git branch --show-current'
S 223 1801507105 '' 'git rev-parse HEAD main'
S 224 1801507268 '' 'echo "  Dogs are welcome on a leash." >> welcome.txt'
S 225 1801507431 '' 'git add welcome.txt'
S 226 1801507594 '' 'git commit -m "Allow dogs on a leash"'
S 227 1801507757 '' 'git log --oneline -3'
S 228 1801507920 '' 'git show --stat --oneline HEAD'
S 229 1801508083 '' 'git show --stat --oneline HEAD~1'
S 230 1801508246 '' 'cd ~/git-lab'
S 231 1801508409 '' 'rm -rf daily'
S 232 1801508572 '' ls
S 233 1801508735 '' 'cd ~/git-lab/city-tours'
S 234 1801508898 '' 'git status --short'
S 235 1801509061 '' 'git log --oneline -1'
F 236 booking.txt <<'FIN'
City Tours: booking information

Office
  Phone: 555-0142
  Open: Monday to Saturday, 9 to 18

How to book
  Call us or visit the office.
  Groups of more than 10: book a week ahead.

Payment
  Cash or card, on the day of the tour.

Cancellation
  Free up to 48 hours before the tour.
FIN
F 237 .gitignore <<'FIN'
# Unfinished tours
drafts/

# Files created by the operating system
.DS_Store
Thumbs.db
FIN
S 238 1801509550 '' 'git add booking.txt'
S 239 1801509713 '' 'git commit -m "Add the booking information"'
S 240 1801509876 '' 'git add .gitignore'
S 241 1801510039 '' 'git commit -m "Ignore drafts and system files"'
F 242 booking.txt <<'FIN'
City Tours: booking information

Office
  Phone: 555-0124
  Open: Monday to Saturday, 9 to 18

How to book
  Call us or visit the office.
  Groups of more than 10: book a week ahead.

Payment
  Cash or card, on the day of the tour.

Cancellation
  Free up to 24 hours before the tour.
FIN
F 243 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 22
hours: 3
FIN
S 244 1801510528 '' 'git status --short'
S 245 1801510691 '' 'git diff'
S 246 1801510854 '' 'git add tours/castle.txt'
S 247 1801511017 '' 'git diff --staged --stat'
S 248 1801511180 '' 'git commit -m "Add the castle tour"'
K 249 1801511343 'y n' 'git add -p booking.txt'
S 250 1801511506 '' 'git diff --staged'
S 251 1801511669 '' 'git commit -m "Fix the office phone number"'
S 252 1801511832 '' 'git diff --stat'
S 253 1801511995 '' 'git add booking.txt'
S 254 1801512158 '' 'git commit -m "Allow free cancellation up to 24 hours" \
    -m "Guides can now be reassigned the day before."'
S 255 1801512321 '' 'git status'
S 256 1801512484 '' 'git log --oneline --stat -3'
S 257 1801512647 '' 'git rev-list --count HEAD'
S 258 1801512810 '' 'mkdir ~/git-lab/ex3'
S 259 1801512973 '' 'cd ~/git-lab/ex3'
S 260 1801513136 '' 'git init -q .'
S 261 1801513299 '' 'echo "Summer party" > poster.txt'
S 262 1801513462 '' 'git add poster.txt'
S 263 1801513625 '' 'git commit -q -m "Add the poster"'
S 264 1801513788 '' 'echo "Summer party, July 12" > poster.txt'
S 265 1801513951 '' 'echo "Band: 400" > budget.txt'
S 266 1801514114 '' 'git add .'
S 267 1801514277 '' 'mkdir ~/git-lab/ex4'
S 268 1801514440 '' 'cd ~/git-lab/ex4'
S 269 1801514603 '' 'git init -q .'
S 270 1801514766 '' 'echo "Welcome" > index.txt'
S 271 1801514929 '' 'echo "theme: dark" > settings.local'
S 272 1801515092 '' 'git add .'
S 273 1801515255 '' 'git commit -q -m "Add the first page"'
S 274 1801515418 '' 'echo "settings.local" > .gitignore'
S 275 1801515581 '' 'git add .gitignore'
S 276 1801515744 '' 'git commit -q -m "Ignore local settings"'
S 277 1801515907 '' 'echo "theme: light" > settings.local'
S 278 1801516070 '' 'git status --short'
S 279 1801516233 '' 'mkdir ~/git-lab/ex5'
S 280 1801516396 '' 'cd ~/git-lab/ex5'
S 281 1801516559 '' 'git init -q .'
S 282 1801516722 '' 'echo "Closed on Mondays" > notice.txt'
S 283 1801516885 '' 'git add notice.txt'
S 284 1801517048 '' 'git commit -q -m "Add the notice"'
S 285 1801517211 '' 'echo "Closed on Tuesdays" > notice.txt'
S 286 1801517374 '' 'git add notice.txt'
S 287 1801517537 '' 'echo "Closed on Tuesdays and Sundays" > notice.txt'
S 288 1801517700 '' 'git commit -q -m "Update the closing days"'
S 289 1801517863 '' 'mkdir ~/git-lab/ex6'
S 290 1801518026 '' 'cd ~/git-lab/ex6'
S 291 1801518189 '' 'git init -q .'
S 292 1801518352 '' 'printf "Bread 2\nMilk 1\nEggs 3\nRice 2\n" > prices.txt'
S 293 1801518515 '' 'git add prices.txt'
S 294 1801518678 '' 'git commit -q -m "Add the price list"'
S 295 1801518841 '' 'printf "Bread 3\nMilk 1\nEggs 3\nRice 1\n" > prices.txt'
S 296 1801519004 '' 'cd ~/git-lab/ex3'
S 297 1801519167 '' 'git status --short'
S 298 1801519330 '' 'git restore --staged budget.txt'
S 299 1801519493 '' 'git status --short'
S 300 1801519656 '' 'git commit -m "Add the date to the poster"'
S 301 1801519819 '' 'git show --stat --oneline HEAD'
S 302 1801519982 '' 'cat budget.txt'
S 303 1801520145 '' 'cd ~/git-lab'
S 304 1801520308 '' 'rm -rf ex3'
S 305 1801520471 '' 'cd ~/git-lab/ex4'
S 306 1801520634 '' 'git ls-files'
S 307 1801520797 '' 'git rm --cached settings.local'
S 308 1801520960 '' 'git status --short'
S 309 1801521123 '' 'git commit -m "Stop tracking local settings"'
S 310 1801521286 '' 'echo "theme: blue" > settings.local'
S 311 1801521449 '' 'git status --short'
S 312 1801521612 '' 'git ls-files'
S 313 1801521775 '' 'cat settings.local'
S 314 1801521938 '' 'cd ~/git-lab'
S 315 1801522101 '' 'rm -rf ex4'
S 316 1801522264 '' 'cd ~/git-lab/ex5'
S 317 1801522427 '' 'git status --short'
S 318 1801522590 '' 'git show HEAD:notice.txt'
S 319 1801522753 '' 'git diff'
S 320 1801522916 '' 'git add notice.txt'
S 321 1801523079 '' 'git diff --staged --stat'
S 322 1801523242 '' 'git commit -m "Add Sundays to the closing days"'
S 323 1801523405 '' 'git status --short'
S 324 1801523568 '' 'cd ~/git-lab'
S 325 1801523731 '' 'rm -rf ex5'
S 326 1801523894 '' 'cd ~/git-lab/ex6'
K 327 1801524057 's y n' 'git add -p prices.txt'
S 328 1801524220 '' 'git diff --staged --stat'
S 329 1801524383 '' 'git commit -m "Raise the bread price"'
S 330 1801524546 '' 'git add prices.txt'
S 331 1801524709 '' 'git commit -m "Lower the rice price"'
S 332 1801524872 '' 'git show --oneline HEAD~1'
S 333 1801525035 '' 'cd ~/git-lab'
S 334 1801525198 '' 'rm -rf ex6'
S 335 1801525361 '' ls
S 336 1801641763 '' 'cd ~/git-lab'
S 337 1801641926 '' 'cp -r city-tours undo'
S 338 1801642089 '' 'cd undo'
S 339 1801642252 '' 'git status --short'
S 340 1801642415 '' 'git log --oneline -3'
F 341 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 2
hours: 3
FIN
S 342 1801642741 '' 'git status --short'
S 343 1801642904 '' 'git diff'
S 344 1801643067 '' 'git restore tours/castle.txt'
S 345 1801643230 '' 'git status --short'
S 346 1801643393 '' 'echo "Bring a hat" >> tours/castle.txt'
S 347 1801643556 '' 'git add tours/castle.txt'
S 348 1801643719 '' 'git restore tours/castle.txt'
S 349 1801643882 '' 'git status --short'
S 350 1801644045 '' 'git restore --staged --worktree tours/castle.txt'
S 351 1801644208 '' 'git status --short'
S 352 1801644371 '' 'mkdir ideas'
S 353 1801644534 '' 'echo "Ghost tour" > ideas/ghosts.txt'
S 354 1801644697 '' 'echo "Try the ferry" > notes.txt'
S 355 1801644860 '' 'git status --short'
S 356 1801645023 '' 'git restore .'
S 357 1801645186 '' 'git status --short'
S 358 1801645349 '' 'cd ~/git-lab/undo'
S 359 1801645512 '' 'git clean -n -d'
S 360 1801645675 '' 'git clean -f -d'
S 361 1801645838 '' 'git status --short'
F 362 tours/museum.txt <<'FIN'
title: City Museum
price: 12
hours: 2
FIN
S 363 1801646164 '' 'git add tours/museum.txt'
S 364 1801646327 '' 'git commit -m "Add the musem tour"'
S 365 1801646490 '' 'git log --oneline -2'
S 366 1801646653 '' 'git commit --amend -m "Add the museum tour"'
S 367 1801646816 '' 'git log --oneline -2'
S 368 1801646979 '' 'echo "Room 1: old maps" > rooms.txt'
S 369 1801647142 '' 'git add rooms.txt'
S 370 1801647305 '' 'git commit --amend --no-edit'
S 371 1801647468 '' 'git show --stat --oneline HEAD'
S 372 1801647631 '' 'echo "Room 2: ships" >> rooms.txt'
S 373 1801647794 '' 'git add rooms.txt'
S 374 1801647957 '' 'git commit -q -m "Add room 2"'
S 375 1801648120 '' 'echo "Room 3: clocks" >> rooms.txt'
S 376 1801648283 '' 'git add rooms.txt'
S 377 1801648446 '' 'git commit -q -m "Add room 3"'
S 378 1801648609 '' 'git log --oneline -4'
S 379 1801648772 '' 'git reset --soft HEAD~2'
S 380 1801648935 '' 'git log --oneline -2'
S 381 1801649098 '' 'git status --short'
S 382 1801649261 '' 'git diff --staged'
S 383 1801649424 '' 'git commit -m "Add rooms 2 and 3"'
S 384 1801649587 '' 'git log --oneline -2'
S 385 1801649750 '' 'git reset HEAD~1'
S 386 1801649913 '' 'git status --short'
S 387 1801650076 '' 'git add rooms.txt'
S 388 1801650239 '' 'git commit -m "Add the ship and clock rooms"'
S 389 1801650402 '' 'echo "Room 4: toys" >> rooms.txt'
S 390 1801650565 '' 'git status --short'
S 391 1801650728 '' 'git reset --hard HEAD~2'
S 392 1801650891 '' 'git status --short'
S 393 1801651054 '' 'git log --oneline -2'
S 394 1801651217 '' ls
S 395 1801651380 '' 'git reflog -4'
S 396 1801651706 '' 'git branch rescue db8e41c'
S 397 1801651869 '' 'git log --oneline -3 rescue'
S 398 1801652032 '' 'git reset --hard rescue'
S 399 1801652195 '' 'git branch -d rescue'
S 400 1801652358 '' 'cat rooms.txt'
S 401 1801652521 '' 'echo "Room 4: toys" >> rooms.txt'
S 402 1801652684 '' 'git reset --keep HEAD~2'
S 403 1801652847 '' 'git log --oneline -1'
S 404 1801653010 '' 'cat rooms.txt'
S 405 1801653173 '' 'git add rooms.txt'
S 406 1801653336 '' 'git commit -m "Add the toy room"'
S 407 1801653499 '' 'git branch safe'
S 408 1801653662 '' 'git reset --keep HEAD~1'
S 409 1801653825 '' 'git log --oneline -1'
S 410 1801653988 '' 'git reset --keep safe'
S 411 1801654151 '' 'git log --oneline -1'
S 412 1801654314 '' 'git branch -d safe'
S 413 1801654477 '' 'git log --oneline -- booking.txt'
S 414 1801654803 '' 'git revert --no-edit 9cdbc07'
S 415 1801654966 '' 'git log --format="%h %s" -3'
S 416 1801655129 '' 'git show --format=%s HEAD'
F 417 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 418 1801655455 '' 'echo "Ask about boats" > boats.txt'
S 419 1801655618 '' 'git status --short'
S 420 1801655781 '' 'git stash push -u -m "Harbor price"'
S 421 1801655944 '' 'git status --short'
S 422 1801656107 '' 'git stash list'
S 423 1801656270 '' 'echo "  Closed on January 1." >> booking.txt'
S 424 1801656433 '' 'git add booking.txt'
S 425 1801656596 '' 'git commit -m "Close the office on January 1"'
S 426 1801656759 '' 'git stash pop --quiet'
S 427 1801656922 '' 'git status --short'
S 428 1801657085 '' 'git stash list'
S 429 1801657248 '' 'git add tours/harbor.txt boats.txt'
S 430 1801657411 '' 'git commit -q -m "Raise the harbor price to 22"'
S 431 1801657574 '' 'echo "Group of 20: 300" > groups.txt'
S 432 1801657737 '' 'git add groups.txt'
S 433 1801657900 '' 'git status --short'
S 434 1801658063 '' 'git reset --hard'
S 435 1801658226 '' ls
S 436 1801658389 '' 'git fsck --no-progress | grep blob'
S 437 1801658715 '' 'git show 702ccbf'
S 438 1801659041 '' 'git show 702ccbf > groups.txt'
S 439 1801659204 '' 'git status --short'
S 440 1801659367 '' 'cd ~/git-lab'
S 441 1801659530 '' 'rm -rf undo'
S 442 1801659693 '' ls
S 443 1801659856 '' 'cd ~/git-lab'
S 444 1801660019 '' 'cp -r city-tours accident'
S 445 1801660182 '' 'cd accident'
S 446 1801660345 '' 'git log --oneline -1'
F 447 tours/bridge.txt <<'FIN'
title: The Seven Bridges
price: 16
hours: 2
FIN
S 448 1801660671 '' 'git add tours/bridge.txt'
S 449 1801660834 '' 'git commit -m "Add the bridges tour"'
F 450 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 24
hours: 3
FIN
S 451 1801661160 '' 'git add tours/castle.txt'
S 452 1801661323 '' 'git commit -m "Raise the castle price to 24"'
S 453 1801661486 '' 'echo "Groups: 10 percent off" > offers.txt'
S 454 1801661649 '' 'git add offers.txt'
S 455 1801661812 '' 'echo "Seniors: 2 off" >> offers.txt'
S 456 1801661975 '' 'echo "Call the printer" > calls.txt'
S 457 1801662138 '' 'git status --short'
S 458 1801662301 '' 'git reset --hard HEAD~2'
S 459 1801662464 '' 'git status --short'
S 460 1801662627 '' 'git log --oneline -1'
S 461 1801662790 '' ls
S 462 1801662953 '' 'ls tours'
S 463 1801663116 '' 'git reflog -3'
S 464 1801663442 '' 'git branch rescue 2a98c1e'
S 465 1801663605 '' 'git log --oneline -3 rescue'
S 466 1801663768 '' 'git diff --stat HEAD rescue'
S 467 1801663931 '' 'git reset --keep rescue'
S 468 1801664094 '' 'git branch -d rescue'
S 469 1801664257 '' 'cat tours/castle.txt'
S 470 1801664420 '' 'git fsck --no-progress'
S 471 1801664746 '' 'git show 79aefd4'
S 472 1801665072 '' 'git show 79aefd4 > offers.txt'
S 473 1801665235 '' 'git add offers.txt'
S 474 1801665398 '' 'git commit -m "Add the group discount"'
S 475 1801665561 '' 'git status --short'
S 476 1801665724 '' 'git log --oneline -4'
S 477 1801665887 '' ls
S 478 1801666050 '' 'cat offers.txt'
S 479 1801666213 '' 'cd ~/git-lab'
S 480 1801666376 '' 'rm -rf accident'
S 481 1801666539 '' ls
S 482 1801666702 '' 'mkdir ~/git-lab/ex3'
S 483 1801666865 '' 'cd ~/git-lab/ex3'
S 484 1801667028 '' 'git init -q .'
S 485 1801667191 '' 'echo "Bread 2" > prices.txt'
S 486 1801667354 '' 'git add prices.txt'
S 487 1801667517 '' 'git commit -q -m "Add the price list"'
S 488 1801667680 '' 'echo "Open 9 to 14" > hours.txt'
S 489 1801667843 '' 'echo "Rye 3" >> prices.txt'
S 490 1801668006 '' 'git add prices.txt'
S 491 1801668169 '' 'git commit -q -m "Add rye bred and opening hours"'
S 492 1801668332 '' 'mkdir ~/git-lab/ex4'
S 493 1801668495 '' 'cd ~/git-lab/ex4'
S 494 1801668658 '' 'git init -q .'
S 495 1801668821 '' 'echo "Welcome to the shop" > home.txt'
S 496 1801668984 '' 'git add home.txt'
S 497 1801669147 '' 'git commit -q -m "Add the home page"'
S 498 1801669310 '' 'echo "Everything at half price" > sale.txt'
S 499 1801669473 '' 'git add sale.txt'
S 500 1801669636 '' 'git commit -q -m "Announce the sale"'
S 501 1801669799 '' 'echo "Phone: 555-0100" > contact.txt'
S 502 1801669962 '' 'git add contact.txt'
S 503 1801670125 '' 'git commit -q -m "Add the contact page"'
S 504 1801670288 '' 'git log --oneline'
S 505 1801670451 '' 'mkdir ~/git-lab/ex5'
S 506 1801670614 '' 'cd ~/git-lab/ex5'
S 507 1801670777 '' 'git init -q .'
S 508 1801670940 '' 'echo "Chapter one" > story.txt'
S 509 1801671103 '' 'git add story.txt'
S 510 1801671266 '' 'git commit -q -m "Start the story"'
S 511 1801671429 '' 'echo "The door was open." >> story.txt'
S 512 1801671592 '' 'git stash push -q -m "Second line"'
S 513 1801671755 '' 'git stash drop -q'
S 514 1801671918 '' 'mkdir ~/git-lab/ex6'
S 515 1801672081 '' 'cd ~/git-lab/ex6'
S 516 1801672244 '' 'git init -q .'
S 517 1801672407 '' 'echo "Guests: 40" > plan.txt'
S 518 1801672570 '' 'git add plan.txt'
S 519 1801672733 '' 'git commit -q -m "Start the plan"'
S 520 1801672896 '' 'echo "Soup, fish, cake" > menu.txt'
S 521 1801673059 '' 'git add menu.txt'
S 522 1801673222 '' 'git commit -q -m "Add the menu"'
S 523 1801673385 '' 'echo "Table 1: family" > tables.txt'
S 524 1801673548 '' 'git add tables.txt'
S 525 1801673711 '' 'git commit -q -m "Add the tables"'
S 526 1801673874 '' 'git reset -q --hard HEAD~1'
S 527 1801674037 '' 'git reset -q --hard HEAD~1'
S 528 1801674200 '' 'echo "Music: from 9" >> plan.txt'
S 529 1801674363 '' 'git add plan.txt'
S 530 1801674526 '' 'git commit -q -m "Add the music"'
S 531 1801674689 '' 'git log --oneline'
S 532 1801674852 '' ls
S 533 1801675015 '' 'cd ~/git-lab/ex3'
S 534 1801675178 '' 'git status --short'
S 535 1801675341 '' 'git add hours.txt'
S 536 1801675504 '' 'git commit -q --amend -m "Add rye bread and opening hours"'
S 537 1801675667 '' 'git show --stat --oneline HEAD'
S 538 1801675830 '' 'git rev-list --count HEAD'
S 539 1801675993 '' 'git status --short'
S 540 1801676156 '' 'cd ~/git-lab'
S 541 1801676319 '' 'rm -rf ex3'
S 542 1801676482 '' 'cd ~/git-lab/ex4'
S 543 1801676808 '' 'git revert --no-edit 4944959'
S 544 1801676971 '' 'git log --oneline'
S 545 1801677134 '' ls
S 546 1801677297 '' 'cd ~/git-lab'
S 547 1801677460 '' 'rm -rf ex4'
S 548 1801677623 '' 'cd ~/git-lab/ex5'
S 549 1801677786 '' 'git stash list'
S 550 1801677949 '' 'git fsck --no-progress'
S 551 1801678438 '' 'git show --stat --format=%s b42f0bc'
S 552 1801678927 '' 'git stash apply --quiet b42f0bc'
S 553 1801679090 '' 'cat story.txt'
S 554 1801679253 '' 'git add story.txt'
S 555 1801679416 '' 'git commit -m "Open the door"'
S 556 1801679579 '' 'cd ~/git-lab'
S 557 1801679742 '' 'rm -rf ex5'
S 558 1801679905 '' 'cd ~/git-lab/ex6'
S 559 1801680068 '' 'git reflog'
S 560 1801680394 '' 'git show --stat --oneline b542557'
S 561 1801680720 '' 'git branch old b542557'
S 562 1801680883 '' 'git restore --source=old menu.txt tables.txt'
S 563 1801681046 '' 'git status --short'
S 564 1801681209 '' 'git add menu.txt tables.txt'
S 565 1801681372 '' 'git commit -m "Bring back the menu and the tables"'
S 566 1801681535 '' 'git branch -D old'
S 567 1801681698 '' 'git log --oneline'
S 568 1801681861 '' 'cat plan.txt'
S 569 1801682024 '' 'cd ~/git-lab'
S 570 1801682187 '' 'rm -rf ex6'
S 571 1801682350 '' ls
S 572 1801814563 '' 'cd ~/git-lab'
S 573 1801814726 '' 'cp -r city-tours branches'
S 574 1801814889 '' 'cd branches'
S 575 1801815052 '' 'git status --short'
S 576 1801815215 '' 'git log --oneline -1'
S 577 1801815378 '' 'git switch -c autumn'
S 578 1801815541 '' 'git branch'
F 579 tours/leaves.txt <<'FIN'
title: Autumn Leaves
price: 14
hours: 2
FIN
S 580 1801815867 '' 'git add tours/leaves.txt'
S 581 1801816030 '' 'git commit -q -m "Add the autumn leaves tour"'
S 582 1801816193 '' 'git log --oneline -2'
F 583 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 22
hours: 2
FIN
S 584 1801816519 '' 'git add tours/castle.txt'
S 585 1801816682 '' 'git commit -q -m "Shorten the castle tour"'
S 586 1801816845 '' 'git switch main'
S 587 1801817008 '' 'ls tours'
S 588 1801817171 '' 'cat tours/castle.txt'
S 589 1801817334 '' 'git switch autumn'
S 590 1801817497 '' 'ls tours'
S 591 1801817660 '' 'git switch -q main'
S 592 1801817823 '' 'git log --oneline --graph --all -4'
S 593 1801817986 '' 'echo "Ask about umbrellas" > notes.txt'
S 594 1801818149 '' 'git switch autumn'
S 595 1801818312 '' 'git status --short'
S 596 1801818475 '' 'git switch -q main'
S 597 1801818638 '' 'echo "guide: Ana" >> tours/castle.txt'
S 598 1801818801 '' 'git switch autumn'
S 599 1801818964 '' 'git branch --show-current'
S 600 1801819127 '' 'git restore tours/castle.txt'
S 601 1801819290 '' 'rm notes.txt'
S 602 1801819453 '' 'git status --short'
S 603 1801819616 '' 'git switch --detach HEAD~2'
S 604 1801819779 '' 'git log --oneline -1'
S 605 1801819942 '' 'git branch'
S 606 1801820105 '' 'grep Phone booking.txt'
S 607 1801820268 '' 'echo "Ideas for spring" > spring.txt'
S 608 1801820431 '' 'git add spring.txt'
S 609 1801820594 '' 'git commit -q -m "Start the spring list"'
S 610 1801820757 '' 'git log --oneline -2'
S 611 1801820920 '' 'git switch main'
S 612 1801821083 '' 'git log --oneline --all -5'
S 613 1801821409 '' 'git branch spring ec865aa'
S 614 1801821572 '' 'git log --oneline -2 spring'
S 615 1801821735 '' 'git switch -q -c emergency'
S 616 1801821898 '' 'echo "Emergency phone: 555-0199" > emergency.txt'
S 617 1801822061 '' 'git add emergency.txt'
S 618 1801822224 '' 'git commit -q -m "Add the emergency phone"'
S 619 1801822387 '' 'git switch main'
S 620 1801822550 '' 'git log --oneline main..emergency'
S 621 1801822713 '' 'git merge emergency'
S 622 1801822876 '' 'git log --oneline -2'
S 623 1801823039 '' 'git branch -d emergency'
S 624 1801823202 '' 'git log --oneline main..autumn'
S 625 1801823365 '' 'git diff --stat main...autumn'
S 626 1801823528 '' 'git merge --no-edit autumn'
S 627 1801823691 '' 'git log --oneline --graph -5'
S 628 1801823854 '' 'ls . tours'
S 629 1801824017 '' 'git show --no-patch --format="%h %s%nparents: %p" HEAD'
S 630 1801824180 '' 'git branch -d autumn'
S 631 1801824343 '' 'git branch'
S 632 1801824506 '' 'git switch -q -c leo-price'
F 633 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 24
hours: 3
FIN
S 634 1801824832 '' 'git add tours/harbor.txt'
S 635 1801824995 '' 'git commit -q -m "Raise the harbor price to 24"'
S 636 1801825158 '' 'git switch main'
F 637 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 638 1801825484 '' 'git add tours/harbor.txt'
S 639 1801825647 '' 'git commit -q -m "Raise the harbor price to 22"'
S 640 1801825810 '' 'git log --oneline --graph --all -3'
S 641 1801825973 '' 'git merge leo-price'
S 642 1801826136 '' 'git status --short'
S 643 1801826299 '' 'cat tours/harbor.txt'
S 644 1801826462 '' 'git merge --abort'
S 645 1801826625 '' 'git status --short'
S 646 1801826788 '' 'git log --oneline -1'
S 647 1801826951 '' 'git config --global merge.conflictStyle zdiff3'
S 648 1801827114 '' 'git merge leo-price'
S 649 1801827277 '' 'cat tours/harbor.txt'
F 650 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 24
hours: 3
FIN
S 651 1801827603 '' 'git diff --check'
S 652 1801827766 '' 'git add tours/harbor.txt'
S 653 1801827929 '' 'git status --short'
S 654 1801828092 '' 'git commit --no-edit'
S 655 1801828255 '' 'git log --oneline --graph -4'
S 656 1801828418 '' 'git branch -d leo-price'
S 657 1801828581 '' 'git branch -d spring'
S 658 1801828744 '' 'git branch'
S 659 1801828907 '' 'git branch -D spring'
S 660 1801829070 '' 'git branch'
S 661 1801829396 '' 'git branch spring ec865aa'
S 662 1801829559 '' 'git log --oneline -1 spring'
S 663 1801829722 '' 'cd ~/git-lab'
S 664 1801829885 '' 'rm -rf branches'
S 665 1801830048 '' ls
S 666 1801830211 '' 'cd ~/git-lab'
S 667 1801830374 '' 'cp -r city-tours conflicts'
S 668 1801830537 '' 'cd conflicts'
S 669 1801830700 '' 'git switch -c leo'
F 670 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 18
hours: 3
FIN
S 671 1801831026 '' 'git add tours/old-town.txt'
S 672 1801831189 '' 'git commit -q -m "Make the old town tour longer"'
S 673 1801831352 '' 'git rm -q tours/castle.txt'
S 674 1801831515 '' 'git commit -q -m "Remove the castle tour"'
F 675 tours/night.txt <<'FIN'
title: Ghosts of the Old Town
price: 17
hours: 2
FIN
S 676 1801831841 '' 'git add tours/night.txt'
S 677 1801832004 '' 'git commit -q -m "Add a ghost tour"'
S 678 1801832167 '' 'git log --oneline -4'
S 679 1801832330 '' 'git switch main'
F 680 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 20
hours: 2
FIN
F 681 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 25
hours: 3
FIN
F 682 tours/night.txt <<'FIN'
title: Night Photo Walk
price: 21
hours: 2
FIN
S 683 1801832982 '' 'git add tours/old-town.txt'
S 684 1801833145 '' 'git commit -q -m "Raise the old town price to 20"'
S 685 1801833308 '' 'git add tours/castle.txt'
S 686 1801833471 '' 'git commit -q -m "Raise the castle price to 25"'
S 687 1801833634 '' 'git add tours/night.txt'
S 688 1801833797 '' 'git commit -q -m "Add a night photo tour"'
S 689 1801833960 '' 'git log --oneline --graph --all -7'
S 690 1801834123 '' 'git merge leo'
S 691 1801834286 '' 'git status --short'
S 692 1801834449 '' 'cat tours/old-town.txt'
F 693 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 20
hours: 3
FIN
S 694 1801834775 '' 'git add tours/old-town.txt'
S 695 1801834938 '' 'git status --short'
S 696 1801835101 '' 'git log --oneline main..leo -- tours/castle.txt'
S 697 1801835264 '' 'git log --oneline leo..main -- tours/castle.txt'
S 698 1801835427 '' 'git rm -q tours/castle.txt'
S 699 1801835590 '' 'git status --short'
S 700 1801835753 '' 'cat tours/night.txt'
S 701 1801835916 '' 'git restore --ours tours/night.txt'
S 702 1801836079 '' 'git show leo:tours/night.txt > tours/ghosts.txt'
S 703 1801836242 '' 'cat tours/night.txt tours/ghosts.txt'
S 704 1801836405 '' 'git add tours/night.txt tours/ghosts.txt'
S 705 1801836568 '' 'git status --short'
S 706 1801836731 '' 'git diff --check --staged'
S 707 1801836894 '' 'git commit --no-edit'
S 708 1801837057 '' 'git status --short'
S 709 1801837220 '' 'git log --oneline --graph -8'
S 710 1801837383 '' 'ls tours'
S 711 1801837546 '' 'cat tours/old-town.txt'
S 712 1801837709 '' 'git branch -d leo'
S 713 1801838035 '' 'cd ~/git-lab'
S 714 1801838198 '' 'rm -rf conflicts'
S 715 1801838361 '' ls
S 716 1801838524 '' 'mkdir ~/git-lab/ex3'
S 717 1801838687 '' 'cd ~/git-lab/ex3'
S 718 1801838850 '' 'git init -q .'
S 719 1801839013 '' 'echo "Bread 2" > prices.txt'
S 720 1801839176 '' 'git add prices.txt'
S 721 1801839339 '' 'git commit -q -m "Add the price list"'
S 722 1801839502 '' 'echo "Open 9 to 14" > hours.txt'
S 723 1801839665 '' 'git add hours.txt'
S 724 1801839828 '' 'git commit -q -m "Add the opening hours"'
S 725 1801839991 '' 'echo "Idea: online shop" > shop.txt'
S 726 1801840154 '' 'git add shop.txt'
S 727 1801840317 '' 'git commit -q -m "Start the online shop"'
S 728 1801840480 '' 'echo "Pay by card" >> shop.txt'
S 729 1801840643 '' 'git add shop.txt'
S 730 1801840806 '' 'git commit -q -m "Accept cards in the shop"'
S 731 1801840969 '' 'mkdir ~/git-lab/ex4'
S 732 1801841132 '' 'cd ~/git-lab/ex4'
S 733 1801841295 '' 'git init -q .'
S 734 1801841458 '' 'printf "Soup 5\nFish 12\nCake 4\n" > menu.txt'
S 735 1801841621 '' 'git add menu.txt'
S 736 1801841784 '' 'git commit -q -m "Add the menu"'
S 737 1801841947 '' 'printf "Soup 5\nFish 14\nCake 4\n" > menu.txt'
S 738 1801842110 '' 'git commit -q -a -m "Raise the fish price to 14"'
S 739 1801842273 '' 'printf "Soup 5\nFish 14, with rice\nCake 4\n" > menu.txt'
S 740 1801842436 '' 'git commit -q -a -m "Serve the fish with rice"'
S 741 1801842599 '' 'mkdir ~/git-lab/ex5'
S 742 1801842762 '' 'cd ~/git-lab/ex5'
S 743 1801842925 '' 'git init -q .'
S 744 1801843088 '' 'echo "Chapter one" > book.txt'
S 745 1801843251 '' 'git add book.txt'
S 746 1801843414 '' 'git commit -q -m "Start the book"'
S 747 1801843577 '' 'git switch -q -c ending'
S 748 1801843740 '' 'echo "They all go home." >> book.txt'
S 749 1801843903 '' 'git commit -q -a -m "Write the ending"'
S 750 1801844066 '' 'git switch -q main'
S 751 1801844229 '' 'git branch -q -D ending'
S 752 1801844392 '' 'mkdir ~/git-lab/ex6'
S 753 1801844555 '' 'cd ~/git-lab/ex6'
S 754 1801844718 '' 'git init -q .'
S 755 1801844881 '' 'echo "Party: June 5" > plan.txt'
S 756 1801845044 '' 'git add plan.txt'
S 757 1801845207 '' 'git commit -q -m "Start the plan"'
S 758 1801845370 '' 'git switch -q -c leo'
S 759 1801845533 '' 'echo "Party: June 12" > plan.txt'
S 760 1801845696 '' 'git commit -q -a -m "Move the party to June 12"'
S 761 1801845859 '' 'git switch -q main'
S 762 1801846022 '' 'echo "Party: June 19" > plan.txt'
S 763 1801846185 '' 'git commit -q -a -m "Move the party to June 19"'
S 764 1801846348 '' 'git merge leo'
S 765 1801846511 '' 'git add .'
S 766 1801846674 '' 'git commit -q -m "Merge branch '"'"'leo'"'"'"'
S 767 1801846837 '' 'echo "Music: Ana" > music.txt'
S 768 1801847000 '' 'git add music.txt'
S 769 1801847163 '' 'git commit -q -m "Add the music"'
S 770 1801847326 '' 'git status --short'
S 771 1801847489 '' 'cd ~/git-lab/ex3'
S 772 1801847652 '' 'git branch shop'
S 773 1801847815 '' 'git reset --keep HEAD~2'
S 774 1801847978 '' 'git log --oneline --graph --all'
S 775 1801848141 '' ls
S 776 1801848304 '' 'git switch -q shop'
S 777 1801848467 '' ls
S 778 1801848630 '' 'cd ~/git-lab'
S 779 1801848793 '' 'rm -rf ex3'
S 780 1801848956 '' 'cd ~/git-lab/ex4'
S 781 1801849119 '' 'git log --oneline'
S 782 1801849445 '' 'git revert --no-edit adea4a1'
S 783 1801849608 '' 'git status --short'
S 784 1801849771 '' 'cat menu.txt'
S 785 1801849934 '' 'printf "Soup 5\nFish 12, with rice\nCake 4\n" > menu.txt'
S 786 1801850097 '' 'git diff --check'
S 787 1801850260 '' 'git add menu.txt'
S 788 1801850423 '' 'git revert --continue --no-edit'
S 789 1801850586 '' 'git log --oneline'
S 790 1801850749 '' 'cat menu.txt'
S 791 1801850912 '' 'cd ~/git-lab'
S 792 1801851075 '' 'rm -rf ex4'
S 793 1801851238 '' 'cd ~/git-lab/ex5'
S 794 1801851401 '' 'git reflog --no-decorate'
S 795 1801851727 '' 'git branch ending 6b73057'
S 796 1801851890 '' 'git log --oneline --graph --all'
S 797 1801852053 '' 'git merge ending'
S 798 1801852216 '' 'git branch -d ending'
S 799 1801852379 '' 'cat book.txt'
S 800 1801852542 '' 'cd ~/git-lab'
S 801 1801852705 '' 'rm -rf ex5'
S 802 1801852868 '' 'cd ~/git-lab/ex6'
S 803 1801853031 '' 'git grep -n -E "^(<<<<<<<|=======|>>>>>>>)"'
S 804 1801853194 '' 'cat plan.txt'
S 805 1801853357 '' 'git log --oneline --graph'
S 806 1801853520 '' 'echo "Party: June 19" > plan.txt'
S 807 1801853683 '' 'git grep -c -E "^(<<<<<<<|=======|>>>>>>>)"'
S 808 1801853846 '' 'git diff --stat'
S 809 1801854009 '' 'git add plan.txt'
S 810 1801854172 '' 'git commit -m "Remove the conflict markers from the plan"'
S 811 1801854335 '' 'cd ~/git-lab'
S 812 1801854498 '' 'rm -rf ex6'
S 813 1801854661 '' ls
S 814 1802073763 '' 'cd ~/git-lab'
S 815 1802073926 '' 'git init -q --bare server.git'
S 816 1802074089 '' 'git clone -q city-tours maya'
S 817 1802074252 '' 'cd maya'
S 818 1802074415 '' 'git remote remove origin'
S 819 1802074578 '' 'git remote add origin ../server.git'
S 820 1802074741 '' 'git remote -v'
S 821 1802074904 '' 'git push -u origin main'
S 822 1802075067 '' 'git status'
S 823 1802075230 '' 'git branch -a'
S 824 1802075393 '' 'cd ~/git-lab'
S 825 1802075556 '' 'git --git-dir=server.git log --oneline --no-decorate -2'
S 826 1802075719 '' 'git clone server.git leo'
S 827 1802075882 '' 'cd leo'
S 828 1802076045 '' ls
S 829 1802076208 '' 'git branch -a'
S 830 1802076371 '' 'git remote -v'
S 831 1802076534 '' 'git config user.name "Leo Rivas"'
S 832 1802076697 '' 'git config user.email "leo@example.com"'
F 833 tours/river.txt <<'FIN'
title: River Cruise
price: 28
hours: 1
FIN
S 834 1802077023 '' 'git add tours/river.txt'
S 835 1802077186 '' 'git commit -q -m "Add the river cruise"'
S 836 1802077349 '' 'git status -sb'
S 837 1802077512 '' 'git push'
S 838 1802077675 '' 'cd ../maya'
S 839 1802077838 '' 'git status -sb'
S 840 1802078001 '' 'git fetch'
S 841 1802078164 '' 'git status -sb'
S 842 1802078327 '' 'git log --oneline main..origin/main'
S 843 1802078490 '' 'ls tours'
S 844 1802078653 '' 'git merge origin/main'
S 845 1802078816 '' 'git config --global pull.ff only'
S 846 1802078979 '' 'cd ../leo'
S 847 1802079142 '' 'echo "Meeting point: main square" > meeting.txt'
S 848 1802079305 '' 'git add meeting.txt'
S 849 1802079468 '' 'git commit -q -m "Add the meeting point"'
S 850 1802079631 '' 'git push -q'
S 851 1802079794 '' 'cd ../maya'
S 852 1802079957 '' 'git pull'
S 853 1802080120 '' 'cd ../leo'
S 854 1802080283 '' 'echo "guide: Leo" >> tours/river.txt'
S 855 1802080446 '' 'git commit -q -a -m "Name the river guide"'
S 856 1802080609 '' 'git push -q'
S 857 1802080772 '' 'cd ../maya'
F 858 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 859 1802081098 '' 'git commit -q -a -m "Raise the harbor price to 22"'
S 860 1802081261 '' 'git status -sb'
S 861 1802081424 '' 'git push'
S 862 1802081587 '' 'git fetch'
S 863 1802081750 '' 'git status -sb'
S 864 1802081913 '' 'git log --oneline --graph --all -3'
S 865 1802082076 '' 'git diff --stat main...origin/main'
S 866 1802082239 '' 'git merge --no-edit origin/main'
S 867 1802082402 '' 'git push'
S 868 1802082565 '' 'git switch -c autumn'
F 869 tours/leaves.txt <<'FIN'
title: Autumn Leaves
price: 14
hours: 2
FIN
S 870 1802082891 '' 'git add tours/leaves.txt'
S 871 1802083054 '' 'git commit -q -m "Add the autumn leaves tour"'
S 872 1802083217 '' 'git push -u origin autumn'
S 873 1802083380 '' 'cd ../leo'
S 874 1802083543 '' 'git fetch'
S 875 1802083706 '' 'git branch'
S 876 1802083869 '' 'git switch autumn'
S 877 1802084032 '' 'echo "guide: Leo" >> tours/leaves.txt'
S 878 1802084195 '' 'git commit -q -a -m "Name the autumn guide"'
S 879 1802084358 '' 'git push -q'
S 880 1802084521 '' 'cd ../maya'
S 881 1802084684 '' 'git pull -q'
S 882 1802084847 '' 'git log --oneline -2'
S 883 1802085010 '' 'git switch main'
S 884 1802085173 '' 'git merge -q autumn'
S 885 1802085336 '' 'git push -q'
S 886 1802085499 '' 'git log --oneline main..autumn'
S 887 1802085662 '' 'git push origin --delete autumn'
S 888 1802085825 '' 'git branch -d autumn'
S 889 1802085988 '' 'cd ../leo'
S 890 1802086151 '' 'git switch -q main'
S 891 1802086314 '' 'git pull -q'
S 892 1802086477 '' 'git fetch --prune'
S 893 1802086640 '' 'git branch -vv'
S 894 1802086803 '' 'git branch -d autumn'
S 895 1802086966 '' 'cd ~/git-lab'
S 896 1802087129 '' 'rm -rf server.git maya leo'
S 897 1802087292 '' ls
S 898 1802087455 '' 'cd ~/git-lab'
S 899 1802087618 '' 'git clone -q --bare city-tours server.git'
S 900 1802087781 '' 'git clone -q server.git maya'
S 901 1802087944 '' 'git clone -q server.git leo'
S 902 1802088107 '' ls
S 903 1802088270 '' 'cd leo'
S 904 1802088433 '' 'git config user.name "Leo Rivas"'
S 905 1802088596 '' 'git config user.email "leo@example.com"'
F 906 tours/old-town.txt <<'FIN'
title: Old Town on Foot
price: 18
hours: 2
FIN
F 907 tours/river.txt <<'FIN'
title: River Cruise
price: 28
hours: 1
FIN
S 908 1802089085 '' 'git commit -q -a -m "Name the tour Old Town on Foot"'
S 909 1802089248 '' 'git add tours/river.txt'
S 910 1802089411 '' 'git commit -q -m "Add the river cruise"'
S 911 1802089574 '' 'git status -sb'
S 912 1802089737 '' 'git log --oneline origin/main..main'
S 913 1802089900 '' 'cd ../maya'
F 914 tours/old-town.txt <<'FIN'
title: Old Town Stories
price: 18
hours: 2
FIN
S 915 1802090226 '' 'git commit -q -a -m "Name the tour Old Town Stories"'
S 916 1802090389 '' 'git push'
S 917 1802090552 '' 'cd ../leo'
S 918 1802090715 '' 'git push'
S 919 1802090878 '' 'git fetch'
S 920 1802091041 '' 'git status -sb'
S 921 1802091204 '' 'git log --format="%h %an: %s" main..origin/main'
S 922 1802091367 '' 'git diff --stat main...origin/main'
S 923 1802091530 '' 'git merge origin/main'
S 924 1802091693 '' 'git status --short'
S 925 1802091856 '' 'cat tours/old-town.txt'
F 926 tours/old-town.txt <<'FIN'
title: Old Town Stories on Foot
price: 18
hours: 2
FIN
S 927 1802092182 '' 'git diff --check'
S 928 1802092345 '' 'git add tours/old-town.txt'
S 929 1802092508 '' 'git commit -q --no-edit'
S 930 1802092671 '' 'git push'
S 931 1802092834 '' 'cd ../maya'
S 932 1802092997 '' 'git pull -q'
S 933 1802093160 '' 'echo "Meeting point: main square" > meeting.txt'
S 934 1802093323 '' 'git add meeting.txt'
S 935 1802093486 '' 'git commit -q -m "Add the meeting point"'
S 936 1802093649 '' 'echo "Call Ana on Tuesday" > notes.txt'
S 937 1802093812 '' 'git status -sb'
S 938 1802093975 '' 'git push -q'
S 939 1802094138 '' 'git status -sb'
S 940 1802094301 '' 'cd ~/git-lab'
S 941 1802094464 '' 'rm -rf maya'
S 942 1802094627 '' 'git clone -q server.git maya'
S 943 1802094790 '' 'cd maya'
S 944 1802094953 '' ls
S 945 1802095116 '' 'git status -sb'
S 946 1802095279 '' 'git log --graph --format="%an: %s" -6'
S 947 1802095442 '' 'cat tours/old-town.txt'
S 948 1802095605 '' 'git rev-parse main'
S 949 1802095768 '' 'cd ../leo'
S 950 1802095931 '' 'git pull -q'
S 951 1802096094 '' 'git rev-parse main'
S 952 1802096257 '' 'cd ~/git-lab'
S 953 1802096420 '' 'git --git-dir=server.git rev-parse main'
S 954 1802096583 '' 'cd ~/git-lab'
S 955 1802096746 '' 'rm -rf server.git maya leo'
S 956 1802096909 '' ls
S 957 1802097072 '' 'mkdir ~/git-lab/ex3'
S 958 1802097235 '' 'cd ~/git-lab/ex3'
S 959 1802097398 '' 'git init -q --bare server.git'
S 960 1802097561 '' 'git clone -q ../city-tours maya'
S 961 1802097724 '' 'cd maya'
S 962 1802097887 '' 'git remote remove origin'
S 963 1802098050 '' 'git remote add origin ../sever.git'
S 964 1802098213 '' 'mkdir ~/git-lab/ex4'
S 965 1802098376 '' 'cd ~/git-lab/ex4'
S 966 1802098539 '' 'git init -q start'
S 967 1802098702 '' 'cd start'
S 968 1802098865 '' 'printf "Mon Ana\nTue Leo\nWed Ana\nThu Leo\n" > week.txt'
S 969 1802099028 '' 'git add week.txt'
S 970 1802099191 '' 'git commit -q -m "Add the shifts"'
S 971 1802099354 '' 'cd ..'
S 972 1802099517 '' 'git clone -q --bare start server.git'
S 973 1802099680 '' 'git clone -q server.git leo'
S 974 1802099843 '' 'git clone -q server.git maya'
S 975 1802100006 '' 'cd leo'
S 976 1802100169 '' 'printf "Mon Eva\nTue Leo\nWed Ana\nThu Leo\n" > week.txt'
S 977 1802100332 '' 'git commit -q -a -m "Give Monday to Eva"'
S 978 1802100495 '' 'git push -q'
S 979 1802100658 '' 'cd ../maya'
S 980 1802100821 '' 'printf "Mon Ana\nTue Leo\nWed Ana\nThu Eva\n" > week.txt'
S 981 1802100984 '' 'mkdir ~/git-lab/ex5'
S 982 1802101147 '' 'cd ~/git-lab/ex5'
S 983 1802101310 '' 'git clone -q --bare ../city-tours server.git'
S 984 1802101473 '' 'git clone -q server.git maya'
S 985 1802101636 '' 'cd maya'
S 986 1802101799 '' 'echo "Idea: online shop" > shop.txt'
S 987 1802101962 '' 'git add shop.txt'
S 988 1802102125 '' 'git commit -q -m "Start the online shop"'
S 989 1802102288 '' 'git push -q'
S 990 1802102451 '' 'mkdir ~/git-lab/ex6'
S 991 1802102614 '' 'cd ~/git-lab/ex6'
S 992 1802102777 '' 'git clone -q --bare ../city-tours server.git'
S 993 1802102940 '' 'git clone -q server.git maya'
S 994 1802103103 '' 'git clone -q server.git leo'
S 995 1802103266 '' 'cd maya'
S 996 1802103429 '' 'echo "Winter: 10 to 17" > winter.txt'
S 997 1802103592 '' 'git add winter.txt'
S 998 1802103755 '' 'git commit -q -m "Add the winter hours"'
S 999 1802103918 '' 'git push -q'
S 1000 1802104081 '' 'cd ../leo'
S 1001 1802104244 '' 'echo "Parking behind the office" > parking.txt'
S 1002 1802104407 '' 'git add parking.txt'
S 1003 1802104570 '' 'git commit -q -m "Add the parking note"'
S 1004 1802104733 '' 'git push -q --force'
S 1005 1802104896 '' 'cd ~/git-lab/ex3/maya'
S 1006 1802105059 '' 'git push -u origin main'
S 1007 1802105222 '' 'git remote -v'
S 1008 1802105385 '' 'git remote set-url origin ../server.git'
S 1009 1802105548 '' 'git push -u origin main'
S 1010 1802105711 '' 'git status -sb'
S 1011 1802105874 '' 'cd ~/git-lab'
S 1012 1802106037 '' 'rm -rf ex3'
S 1013 1802106200 '' 'cd ~/git-lab/ex4/maya'
S 1014 1802106363 '' 'git pull'
S 1015 1802106526 '' 'git stash push -q'
S 1016 1802106689 '' 'git pull -q'
S 1017 1802106852 '' 'git stash pop --quiet'
S 1018 1802107015 '' 'cat week.txt'
S 1019 1802107178 '' 'git commit -q -a -m "Give Thursday to Eva"'
S 1020 1802107341 '' 'git push -q'
S 1021 1802107504 '' 'git status -sb'
S 1022 1802107667 '' 'cd ~/git-lab'
S 1023 1802107830 '' 'rm -rf ex4'
S 1024 1802107993 '' 'cd ~/git-lab/ex5/maya'
S 1025 1802108156 '' 'git switch -q -c shop'
S 1026 1802108319 '' 'git push -q -u origin shop'
S 1027 1802108482 '' 'git switch -q main'
S 1028 1802108645 '' 'git revert --no-edit HEAD'
S 1029 1802108808 '' 'git push -q'
S 1030 1802108971 '' 'git branch -vv'
S 1031 1802109134 '' ls
S 1032 1802109297 '' 'git switch -q shop'
S 1033 1802109460 '' 'git merge -q main'
S 1034 1802109623 '' 'git revert --no-edit HEAD'
S 1035 1802109786 '' ls
S 1036 1802109949 '' 'git push -q'
S 1037 1802110112 '' 'cd ~/git-lab'
S 1038 1802110275 '' 'rm -rf ex5'
S 1039 1802110438 '' 'cd ~/git-lab/ex6/maya'
S 1040 1802110601 '' 'git --git-dir=../server.git log --oneline -2'
S 1041 1802110764 '' 'git fetch'
S 1042 1802110927 '' 'git status -sb'
S 1043 1802111090 '' 'git log --oneline origin/main..main'
S 1044 1802111253 '' 'git merge -q --no-edit origin/main'
S 1045 1802111416 '' 'git push -q'
S 1046 1802111579 '' 'git log --oneline --graph --no-decorate -4'
S 1047 1802111742 '' ls
S 1048 1802111905 '' 'cd ~/git-lab'
S 1049 1802112068 '' 'rm -rf ex6'
S 1050 1802112231 '' ls
S 1051 1802332963 '' 'ls ~/.ssh'
C 1052 1802333126 '|a long pass phrase|a long pass phrase' 'ssh-keygen -t ed25519 -C "laptop"'
S 1053 1802333289 '' 'ls ~/.ssh'
S 1054 1802333452 '' 'cat ~/.ssh/id_ed25519.pub'
H 1055 1802333615 '' gh-key
C 1056 1802333778 'yes|a long pass phrase' 'ssh -T git@github.com'
S 1057 1802333941 '' 'eval "$(ssh-agent -s)"'
C 1058 1802334104 'a long pass phrase' ssh-add
S 1059 1802334267 '' 'ssh -T git@github.com'
C 1060 1802334430 yes 'ssh -T -p 443 git@ssh.github.com'
S 1061 1802334593 '' 'printf '"'"'%s\n'"'"' "Host github.com" "  Hostname ssh.github.com" \
"  Port 443" "  User git" >> ~/.ssh/config'
S 1062 1802334756 '' 'cat ~/.ssh/config'
H 1063 1802334919 '' 'rm ~/.ssh/config'
S 1064 1802335082 '' 'cd ~/git-lab/city-tours'
S 1065 1802335245 '' 'git rev-parse --show-object-format'
S 1066 1802335408 '' 'cd ~/git-lab/city-tours'
S 1067 1802335571 '' 'git status -sb'
S 1068 1802335734 '' 'git log --oneline --no-decorate'
S 1069 1802335897 '' 'git log --all --name-only --format= | sort -u'
S 1070 1802336060 '' 'git log --all --format='"'"'%an <%ae>%n%cn <%ce>'"'"' | sort -u'
S 1071 1802336223 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1072 1802336386 '' 'git config user.email'
H 1073 1802336549 '' 'gh-new city-tours'
S 1074 1802336712 '' 'git remote add origin \
git@github.com:maya-example/city-tours.git'
S 1075 1802336875 '' 'git remote -v'
S 1076 1802337038 '' 'git push -u origin main'
S 1077 1802337201 '' 'git status -sb'
F 1078 README.md <<'FIN'
# City Tours

Guided tours of the city, one text file per tour.

- `tours/`: title, price, and hours of each tour
- `booking.txt`: phone number and cancellation policy
FIN
S 1079 1802337527 '' 'git add README.md'
S 1080 1802337690 '' 'git commit -q -m "Add a README"'
S 1081 1802337853 '' 'git log --format='"'"'%an <%ae>'"'"' -1'
S 1082 1802338016 '' 'git push'
S 1083 1802338179 '' 'cd ~/git-lab'
S 1084 1802338342 '' 'git clone git@github.com:maya-example/city-tours.git check'
S 1085 1802338505 '' 'cd check'
S 1086 1802338668 '' 'git log --oneline -3'
S 1087 1802338831 '' ls
S 1088 1802338994 '' 'git log --format='"'"'%h %ae'"'"' -2'
S 1089 1802339157 '' 'git -C ../city-tours status -sb'
S 1090 1802339320 '' 'cd ~/git-lab'
S 1091 1802339483 '' 'rm -rf check'
S 1092 1802339646 '' ls
S 1093 1802339809 '' 'mkdir ~/git-lab/ex3'
S 1094 1802339972 '' 'cd ~/git-lab/ex3'
S 1095 1802340135 '' 'git init -q .'
S 1096 1802340298 '' 'git config user.email "maya.torres@home.example"'
S 1097 1802340461 '' 'echo "Bus stop: Main Square" > bus.txt'
S 1098 1802340624 '' 'git add bus.txt'
S 1099 1802340787 '' 'git commit -q -m "Add the bus stop"'
S 1100 1802340950 '' 'git config user.email "maya@example.com"'
S 1101 1802341113 '' 'echo "Tram stop: Old Bridge" > tram.txt'
S 1102 1802341276 '' 'git add tram.txt'
S 1103 1802341439 '' 'git commit -q -m "Add the tram stop"'
S 1104 1802341602 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1105 1802341765 '' 'echo "Taxi stand: Harbor" > taxi.txt'
S 1106 1802341928 '' 'git add taxi.txt'
S 1107 1802342091 '' 'git commit -q -m "Add the taxi stand"'
S 1108 1802342254 '' 'cd ~/git-lab'
S 1109 1802342417 '' 'git clone -q git@github.com:maya-example/city-tours.git ex4'
S 1110 1802342580 '' 'cd ex4'
S 1111 1802342743 '' 'mkdir ~/git-lab/ex5'
S 1112 1802342906 '' 'cd ~/git-lab/ex5'
S 1113 1802343069 '' 'git init -q web'
S 1114 1802343232 '' 'cd web'
S 1115 1802343395 '' 'echo "Example license text" > LICENSE'
S 1116 1802343558 '' 'git add LICENSE'
S 1117 1802343721 '' 'git commit -q -m "Initial commit"'
S 1118 1802343884 '' 'cd ..'
S 1119 1802344047 '' 'git clone -q --bare web server.git'
S 1120 1802344210 '' 'git clone -q ../city-tours mine'
S 1121 1802344373 '' 'cd mine'
S 1122 1802344536 '' 'git remote remove origin'
S 1123 1802344699 '' 'git remote add origin ../server.git'
S 1124 1802344862 '' 'mkdir ~/git-lab/ex6'
S 1125 1802345025 '' 'cd ~/git-lab/ex6'
S 1126 1802345188 '' 'git init -q --bare server.git'
S 1127 1802345351 '' 'git init -q --object-format=sha256 menu'
S 1128 1802345514 '' 'cd menu'
S 1129 1802345677 '' 'echo "Soup 4.50" > menu.txt'
S 1130 1802345840 '' 'git add menu.txt'
S 1131 1802346003 '' 'git commit -q -m "Add the menu"'
S 1132 1802346166 '' 'echo "Salad 5.20" >> menu.txt'
S 1133 1802346329 '' 'git commit -q -a -m "Add the salad"'
S 1134 1802346492 '' 'git remote add origin ../server.git'
S 1135 1802346655 '' 'cd ~/git-lab/ex3'
S 1136 1802346818 '' 'git log --format='"'"'%h %ae'"'"''
S 1137 1802346981 '' 'git log --all --format='"'"'%ae%n%ce'"'"' | sort -u'
S 1138 1802347144 '' 'cd ~/git-lab'
S 1139 1802347307 '' 'rm -rf ex3'
S 1140 1802347470 '' 'cd ~/git-lab/ex4'
S 1141 1802347633 '' 'git remote set-url origin \
ssh://git@ssh.github.com:443/maya-example/city-tours.git'
S 1142 1802347796 '' 'git remote get-url origin'
S 1143 1802347959 '' 'git fetch'
S 1144 1802348122 '' 'git status -sb'
S 1145 1802348285 '' 'git remote set-url origin \
git@github.com:maya-example/city-tours.git'
S 1146 1802348448 '' 'git remote get-url origin'
S 1147 1802348611 '' 'cd ~/git-lab'
S 1148 1802348774 '' 'rm -rf ex4'
S 1149 1802348937 '' 'cd ~/git-lab/ex5/mine'
S 1150 1802349100 '' 'git push -u origin main'
S 1151 1802349263 '' 'git fetch'
S 1152 1802349426 '' 'git log --oneline origin/main'
S 1153 1802349589 '' 'git merge origin/main'
S 1154 1802349752 '' 'git merge --no-edit --allow-unrelated-histories \
origin/main'
S 1155 1802349915 '' 'git push -q -u origin main'
S 1156 1802350078 '' 'git log --oneline --graph --no-decorate -4'
S 1157 1802350241 '' ls
S 1158 1802350404 '' 'cd ~/git-lab'
S 1159 1802350567 '' 'rm -rf ex5'
S 1160 1802350730 '' 'cd ~/git-lab/ex6/menu'
S 1161 1802350893 '' 'git push -u origin main'
S 1162 1802351056 '' 'git rev-parse --show-object-format'
S 1163 1802351219 '' 'git --git-dir=../server.git rev-parse --show-object-format'
S 1164 1802351382 '' 'cd ~/git-lab/ex6'
S 1165 1802351545 '' 'git init -q --bare --object-format=sha1 converted.git'
S 1166 1802351708 '' 'git -C menu fast-export --all | \
git --git-dir=converted.git fast-import --quiet'
S 1167 1802351871 '' 'git clone -q converted.git menu-sha1'
S 1168 1802352034 '' 'cd menu-sha1'
S 1169 1802352197 '' 'git log --oneline --no-decorate'
S 1170 1802352360 '' 'cat menu.txt'
S 1171 1802352523 '' 'git remote set-url origin ../server.git'
S 1172 1802352686 '' 'git push -q -u origin main'
S 1173 1802352849 '' 'git status -sb'
S 1174 1802353012 '' 'cd ~/git-lab'
S 1175 1802353175 '' 'rm -rf ex6'
S 1176 1802353338 '' ls
S 1177 1802592163 '' 'cd ~/git-lab'
S 1178 1802592326 '' 'git clone -q city-tours review'
S 1179 1802592489 '' 'cd review'
S 1180 1802592652 '' 'git switch -c updates'
F 1181 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 23
hours: 3
FIN
F 1182 tours/river.txt <<'FIN'
title: River Cruise
price: 25
hours: 1
FIN
S 1183 1802593141 '' 'echo "Lost and found: ask at the office." >> booking.txt'
S 1184 1802593304 '' 'git add .'
S 1185 1802593467 '' 'git commit -q -m "Updates"'
S 1186 1802593630 '' 'git show --stat --oneline HEAD'
S 1187 1802593793 '' 'git branch before-split'
S 1188 1802593956 '' 'git reset HEAD~1'
S 1189 1802594119 '' 'git status --short'
S 1190 1802594282 '' 'git add tours/castle.txt'
S 1191 1802594445 '' 'git commit -q -m "Raise the castle price to 23"'
S 1192 1802594608 '' 'git add tours/river.txt'
S 1193 1802594771 '' 'git commit -q -m "Add the river cruise"'
S 1194 1802594934 '' 'git add booking.txt'
S 1195 1802595097 '' 'git commit -q -m "Say where the lost and found is"'
S 1196 1802595260 '' 'git log --oneline main..updates'
S 1197 1802595423 '' 'git diff before-split'
S 1198 1802595586 '' 'git branch -D before-split'
S 1199 1802595749 '' 'git log --oneline main..updates'
S 1200 1802595912 '' 'git diff --stat main...updates'
S 1201 1802596075 '' 'cd ~/git-lab'
S 1202 1802596238 '' 'rm -rf review'
S 1203 1802596401 '' ls
S 1204 1802596564 '' 'cd ~/git-lab/city-tours'
S 1205 1802596727 '' 'git switch main'
S 1206 1802596890 '' 'git pull'
S 1207 1802597053 '' 'git status --short'
S 1208 1802597216 '' 'git switch -c market'
F 1209 booking.txt <<'FIN'
City Tours: booking information

Office
  Phone: 555-0124
  Open: Monday to Saturday, 9:00 to 18:00

How to book
  Call us or visit the office.
  Market Tour: Saturdays only.
  Groups of more than 10: book a week ahead.

Payment
  Cash or card, on the day of the tour.

Cancellation
  Free up to 48 hours before the tour.
FIN
F 1210 tours/market.txt <<'FIN'
title: Market tour
price: 12
hours: 2
start: Fountain Square
FIN
F 1211 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 20
hours: 3
FIN
S 1212 1802597868 '' 'git status --short'
S 1213 1802598031 '' 'git diff'
S 1214 1802598194 '' 'cat tours/market.txt tours/old-town.txt'
S 1215 1802598357 '' 'git restore tours/castle.txt'
F 1216 tours/market.txt <<'FIN'
title: Market tour
price: 12
hours: 2
FIN
S 1217 1802598683 '' 'git add tours/market.txt'
S 1218 1802598846 '' 'git commit -q -m "Add the market tour"'
K 1219 1802599009 's n y n' 'git add -p booking.txt'
S 1220 1802599172 '' 'git diff --staged'
S 1221 1802599335 '' 'git commit -q -m "Say that the market tour is on Saturdays"'
S 1222 1802599498 '' 'git diff --stat'
S 1223 1802599661 '' 'git restore booking.txt'
S 1224 1802599824 '' 'git status --short'
S 1225 1802599987 '' 'git log --oneline --no-decorate main..'
S 1226 1802600150 '' 'git diff --stat main...'
S 1227 1802600313 '' 'git push -u origin market'
H 1228 1802600476 '' 'gh-pr 3 market'
S 1229 1802600639 '' 'git fetch origin pull/3/head:pr-3'
S 1230 1802600802 '' 'git log --oneline --no-decorate main..pr-3'
S 1231 1802600965 '' 'git diff main...pr-3'
S 1232 1802601128 '' 'git branch -d pr-3'
F 1233 tours/market.txt <<'FIN'
title: Market Tour
price: 12
hours: 2
FIN
S 1234 1802601454 '' 'git diff'
S 1235 1802601617 '' 'git commit -q -a -m "Capitalize the market tour title"'
S 1236 1802601780 '' 'git push'
H 1237 1802601943 '' 'gh-merge 3 market "Add the market tour"'
S 1238 1802602106 '' 'git switch main'
S 1239 1802602269 '' 'git pull --prune'
S 1240 1802602432 '' 'git branch -d market'
S 1241 1802602595 '' 'git status -sb'
S 1242 1802602758 '' 'git log --oneline --no-decorate --graph -6'
S 1243 1802602921 '' 'cat tours/market.txt'
S 1244 1802603084 '' 'git branch'
S 1245 1802603247 '' 'cd ~/git-lab'
S 1246 1802603410 '' 'git clone -q --bare city-tours gifts.git'
S 1247 1802603573 '' 'git clone -q gifts.git ex3'
S 1248 1802603736 '' 'cd ex3'
S 1249 1802603899 '' 'echo "Gift cards: ask at the office." >> booking.txt'
S 1250 1802604062 '' 'git commit -q -a -m "Offer gift cards"'
S 1251 1802604225 '' 'echo "Gift cards are valid for a year." >> booking.txt'
S 1252 1802604388 '' 'git commit -q -a -m "Say how long gift cards last"'
S 1253 1802604551 '' 'git status -sb'
S 1254 1802604714 '' 'cd ~/git-lab'
S 1255 1802604877 '' 'git clone -q city-tours ex4'
S 1256 1802605040 '' 'cd ex4'
S 1257 1802605203 '' 'git switch -q -c parking'
S 1258 1802605366 '' 'echo "Parking: Mill Street" > parking.txt'
S 1259 1802605529 '' 'git add parking.txt'
S 1260 1802605692 '' 'git commit -q -m "Add the parking"'
S 1261 1802605855 '' 'echo "Free on Sundays" >> parking.txt'
S 1262 1802606018 '' 'git commit -q -a -m "Oops, forgot Sundays"'
S 1263 1802606181 '' 'git switch -q main'
S 1264 1802606344 '' 'git branch merged'
S 1265 1802606507 '' 'git branch squashed'
S 1266 1802606670 '' 'mkdir ~/git-lab/ex5'
S 1267 1802606833 '' 'cd ~/git-lab/ex5'
S 1268 1802606996 '' 'git init -q .'
F 1269 prices.txt <<'FIN'
Old Town Walk: 18
Harbor by Night: 20
Castle and Gardens: 22
Market Tour: 12
Night Walk: 16
River Cruise: 25
FIN
S 1270 1802607322 '' 'git add prices.txt'
S 1271 1802607485 '' 'git commit -q -m "Add the price list"'
S 1272 1802607648 '' 'git switch -q -c sort-prices'
F 1273 prices.txt <<'FIN'
Castle and Gardens: 22
Harbor by Night: 20
Market Tour: 12
Night Walk: 19
Old Town Walk: 18
River Cruise: 25
FIN
S 1274 1802607974 '' 'git commit -q -a -m "Sort the price list by name"'
S 1275 1802608137 '' 'cd ~/git-lab'
S 1276 1802608300 '' 'git clone -q --bare city-tours harbor.git'
S 1277 1802608463 '' 'git clone -q harbor.git leo'
S 1278 1802608626 '' 'git clone -q harbor.git ex6'
S 1279 1802608789 '' 'cd ex6'
S 1280 1802608952 '' 'git switch -q -c harbor-hours'
F 1281 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 4
FIN
S 1282 1802609278 '' 'git commit -q -a -m "Make the harbor tour an hour longer"'
S 1283 1802609441 '' 'git push -q -u origin harbor-hours'
S 1284 1802609604 '' 'cd ../leo'
F 1285 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 1286 1802609930 '' 'git commit -q -a -m "Raise the harbor price to 22"'
S 1287 1802610093 '' 'git push -q'
S 1288 1802610256 '' 'cd ../ex6'
S 1289 1802610419 '' 'cd ~/git-lab/ex3'
S 1290 1802610582 '' 'git branch gift-cards'
S 1291 1802610745 '' 'git reset --keep origin/main'
S 1292 1802610908 '' 'git switch gift-cards'
S 1293 1802611071 '' 'git log --oneline main..'
S 1294 1802611234 '' 'git push -q -u origin gift-cards'
S 1295 1802611397 '' 'git status -sb'
S 1296 1802611560 '' 'git log --oneline origin/main..main'
S 1297 1802611723 '' 'cd ~/git-lab'
S 1298 1802611886 '' 'rm -rf ex3 gifts.git'
S 1299 1802612049 '' 'cd ~/git-lab/ex4'
S 1300 1802612212 '' 'git switch -q merged'
S 1301 1802612375 '' 'git merge -q --no-ff --no-edit parking'
S 1302 1802612538 '' 'git log --oneline --no-decorate --graph -3'
S 1303 1802612701 '' 'git switch -q squashed'
S 1304 1802612864 '' 'git merge --squash parking'
S 1305 1802613027 '' 'git commit -q -m "Add the parking information"'
S 1306 1802613190 '' 'git log --oneline --no-decorate -2'
S 1307 1802613353 '' 'git diff merged squashed'
S 1308 1802613516 '' 'git branch -d parking'
S 1309 1802613679 '' 'git diff squashed parking'
S 1310 1802613842 '' 'git branch -D parking'
S 1311 1802614005 '' 'cd ~/git-lab'
S 1312 1802614168 '' 'rm -rf ex4'
S 1313 1802614331 '' 'cd ~/git-lab/ex5'
S 1314 1802614494 '' 'git diff main...sort-prices'
S 1315 1802614657 '' 'git show main:prices.txt | sort > ../before.txt'
S 1316 1802614820 '' 'git show sort-prices:prices.txt | sort > ../after.txt'
S 1317 1802614983 '' 'diff ../before.txt ../after.txt'
S 1318 1802615146 '' 'cd ~/git-lab'
S 1319 1802615309 '' 'rm -rf ex5'
S 1320 1802615472 '' 'rm before.txt after.txt'
S 1321 1802615635 '' 'cd ~/git-lab/ex6'
S 1322 1802615798 '' 'git fetch -q'
S 1323 1802615961 '' 'git merge origin/main'
S 1324 1802616124 '' 'cat tours/harbor.txt'
F 1325 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 4
FIN
S 1326 1802616450 '' 'git add tours/harbor.txt'
S 1327 1802616613 '' 'git commit -q --no-edit'
S 1328 1802616776 '' 'git push -q'
S 1329 1802616939 '' 'git diff origin/main...harbor-hours'
S 1330 1802617102 '' 'cd ~/git-lab'
S 1331 1802617265 '' 'rm -rf ex6 leo harbor.git'
S 1332 1802617428 '' ls
H 1333 1802851363 '' 'export VIEJO="$GIT_EDITOR" GIT_EDITOR=ed-mensaje GIT_SEQUENCE_EDITOR=ed-lista'
S 1334 1802851526 '' 'git config --global core.editor nano'
S 1335 1802851689 '' 'cd ~/git-lab'
S 1336 1802851852 '' 'git clone -q city-tours tidy'
S 1337 1802852015 '' 'cd tidy'
S 1338 1802852178 '' 'git switch -c winter'
F 1339 tours/winter.txt <<'FIN'
title: Winter Lights
price: 15
hours: 2
FIN
S 1340 1802852504 '' 'git add tours/winter.txt'
S 1341 1802852667 '' 'git commit -q -m "Add the winter tour"'
S 1342 1802852830 '' 'echo "Winter Lights: December and January." >> booking.txt'
S 1343 1802852993 '' 'git commit -q -a -m "wip"'
F 1344 tours/winter.txt <<'FIN'
title: Winter Lights
price: 16
hours: 2
FIN
S 1345 1802853319 '' 'git commit -q -a -m "Fix the winter price"'
S 1346 1802853482 '' 'echo "Call the bus company" > notes.txt'
S 1347 1802853645 '' 'git add notes.txt'
S 1348 1802853808 '' 'git commit -q -m "Personal notes"'
S 1349 1802853971 '' 'git log --oneline main..winter'
S 1350 1802854134 '' 'git status --short'
S 1351 1802854297 '' 'git branch before-tidy'
H 1352 1802854460 '' 'ed-lista -p "pick Add the winter tour" "fixup Fix the winter price" "reword wip" "drop Personal notes"; ed-mensaje -p "Say when the winter tour runs"'
S 1353 1802854623 '' 'git rebase -i main'
S 1354 1802854786 '' 'git log --oneline main..winter'
S 1355 1802854949 '' 'git diff --stat before-tidy winter'
S 1356 1802855112 '' 'git reset --keep before-tidy'
S 1357 1802855275 '' 'git log --oneline main..winter'
S 1358 1802855438 '' 'git reset --keep winter@{1}'
S 1359 1802855601 '' 'git log --oneline main..winter'
S 1360 1802855764 '' 'git branch -D before-tidy'
S 1361 1802855927 '' 'git switch -q main'
F 1362 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 23
hours: 3
FIN
S 1363 1802856253 '' 'git commit -q -a -m "Raise the castle price to 23"'
S 1364 1802856416 '' 'git switch -q winter'
S 1365 1802856579 '' 'git log --oneline --no-decorate --graph main winter -4'
S 1366 1802856742 '' 'git branch before-rebase'
S 1367 1802856905 '' 'git rebase main'
S 1368 1802857068 '' 'git log --oneline --no-decorate --graph main winter -4'
S 1369 1802857231 '' 'git diff --stat main...winter'
S 1370 1802857394 '' 'git branch -D before-rebase'
S 1371 1802857557 '' 'git switch -q -c updates main'
S 1372 1802857720 '' 'echo "Lost and found: ask at the office." >> booking.txt'
S 1373 1802857883 '' 'git commit -q -a -m "Say where the lost and found is"'
F 1374 tours/river.txt <<'FIN'
title: River Cruise
price: 25
hours: 1
FIN
S 1375 1802858209 '' 'git add tours/river.txt'
S 1376 1802858372 '' 'git commit -q -m "Add the river cruise"'
S 1377 1802858535 '' 'git log --oneline main..updates'
S 1378 1802858698 '' 'git switch -q -c river main'
S 1379 1802858861 '' 'git cherry-pick 1dab317'
S 1380 1802859024 '' 'git log --oneline main..river'
S 1381 1802859187 '' 'git diff --stat main...river'
H 1382 1802859350 '' 'ed-lista -p "pick Say where the lost and found is" "drop Add the river cruise"'
S 1383 1802859513 '' 'git switch -q updates'
S 1384 1802859676 '' 'git branch before-move'
S 1385 1802859839 '' 'git rebase -i main'
S 1386 1802860002 '' 'git log --oneline main..updates'
S 1387 1802860165 '' 'git diff --stat before-move updates'
S 1388 1802860328 '' 'git branch -D before-move'
S 1389 1802860491 '' 'git switch -q river'
S 1390 1802860654 '' 'git switch -q -c parking'
S 1391 1802860817 '' 'echo "Parking: Mill Street" > parking.txt'
S 1392 1802860980 '' 'git add parking.txt'
S 1393 1802861143 '' 'git commit -q -m "Add the parking information"'
S 1394 1802861306 '' 'git log --oneline main..parking'
S 1395 1802861469 '' 'git branch before-onto'
S 1396 1802861632 '' 'git rebase --onto main river parking'
S 1397 1802861795 '' 'git log --oneline main..parking'
S 1398 1802861958 '' 'git diff --stat main...parking'
S 1399 1802862121 '' 'git branch -D before-onto'
S 1400 1802862284 '' 'cd ~/git-lab'
S 1401 1802862447 '' 'rm -rf tidy'
S 1402 1802862610 '' ls
S 1403 1802862773 '' 'cd ~/git-lab'
S 1404 1802862936 '' 'git clone -q --bare city-tours shared.git'
S 1405 1802863099 '' 'git clone -q shared.git maya'
S 1406 1802863262 '' 'git clone -q shared.git leo'
S 1407 1802863425 '' 'git -C leo config user.name "Leo Rivas"'
S 1408 1802863588 '' 'git -C leo config user.email "leo@example.com"'
S 1409 1802863751 '' 'cd maya'
S 1410 1802863914 '' 'git switch -q -c summer'
S 1411 1802864077 '' 'echo "Summer: open on Sundays too." >> booking.txt'
S 1412 1802864240 '' 'git commit -q -a -m "Open on Sundys in summer"'
S 1413 1802864403 '' 'git push -q -u origin summer'
S 1414 1802864566 '' 'git branch before-amend'
S 1415 1802864729 '' 'git commit -q --amend -m "Open on Sundays in summer"'
S 1416 1802864892 '' 'git push'
S 1417 1802865055 '' 'git push --force-with-lease --force-if-includes'
S 1418 1802865218 '' 'git branch -D before-amend'
S 1419 1802865381 '' 'cd ../leo'
S 1420 1802865544 '' 'git fetch -q'
S 1421 1802865707 '' 'git switch -q summer'
S 1422 1802865870 '' 'echo "Closed in August." >> booking.txt'
S 1423 1802866033 '' 'git commit -q -a -m "Close in August"'
S 1424 1802866196 '' 'git push -q'
S 1425 1802866359 '' 'cd ../maya'
S 1426 1802866522 '' 'git branch before-amend'
S 1427 1802866685 '' 'git commit -q --amend -m "Open on Sundays all summer"'
S 1428 1802866848 '' 'git push --force-with-lease --force-if-includes'
S 1429 1802867011 '' 'git fetch'
S 1430 1802867174 '' 'git push --force-with-lease --force-if-includes'
S 1431 1802867337 '' 'git log --format='"'"'%h %an: %s'"'"' summer..origin/summer'
S 1432 1802867500 '' 'git reset --keep before-amend'
S 1433 1802867663 '' 'git pull'
S 1434 1802867826 '' 'git branch -D before-amend'
S 1435 1802867989 '' 'cd ~/git-lab'
S 1436 1802868152 '' 'rm -rf maya leo shared.git'
S 1437 1802868315 '' ls
S 1438 1802868478 '' 'cd ~/git-lab'
S 1439 1802868641 '' 'git clone -q city-tours mail'
S 1440 1802868804 '' 'cd mail'
S 1441 1802868967 '' 'git log --format='"'"'%ae%n%ce'"'"' | sort | uniq -c'
S 1442 1802869130 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1443 1802869293 '' 'git branch before-email'
S 1444 1802869456 '' 'ME="$(git config user.name) <$(git config user.email)>"'
S 1445 1802869619 '' 'export ME'
S 1446 1802869782 '' 'echo "$ME"'
S 1447 1802869945 '' 'git rebase --root --rebase-merges --exec \
'"'"'git commit -q --amend --no-edit --author="$ME"'"'"''
S 1448 1802870108 '' 'git log --format='"'"'%ae%n%ce'"'"' | sort | uniq -c'
S 1449 1802870271 '' 'git diff before-email'
S 1450 1802870434 '' 'git log --oneline --no-decorate --graph -5'
S 1451 1802870597 '' 'cd ~/git-lab'
S 1452 1802870760 '' 'rm -rf mail'
S 1453 1802870923 '' ls
S 1454 1802871086 '' 'cd ~/git-lab'
S 1455 1802871249 '' 'git clone -q --bare city-tours server.git'
S 1456 1802871412 '' 'git clone -q server.git maya'
S 1457 1802871575 '' 'git clone -q server.git leo'
S 1458 1802871738 '' 'git -C leo config user.name "Leo Rivas"'
S 1459 1802871901 '' 'git -C leo config user.email "leo@example.com"'
S 1460 1802872064 '' 'cd maya'
S 1461 1802872227 '' 'git switch -q -c summer'
F 1462 tours/sunset.txt <<'FIN'
title: Sunset Walk
price: 20
hours: 2
FIN
S 1463 1802872553 '' 'git add tours/sunset.txt'
S 1464 1802872716 '' 'git commit -q -m "Add the sunset tour"'
F 1465 tours/sunset.txt <<'FIN'
title: Sunset Walk
price: 22
hours: 2
FIN
S 1466 1802873042 '' 'git commit -q -a -m "Fix the sunset price"'
F 1467 tours/sunset.txt <<'FIN'
title: Sunset Walk
price: 21
hours: 2
FIN
S 1468 1802873368 '' 'git commit -q -a -m "Fix it again"'
S 1469 1802873531 '' 'git push -q -u origin summer'
S 1470 1802873694 '' 'cd ../leo'
S 1471 1802873857 '' 'git fetch -q'
S 1472 1802874020 '' 'git switch -q summer'
S 1473 1802874183 '' 'echo "Sunset Walk: meet at the harbor." >> booking.txt'
S 1474 1802874346 '' 'git commit -q -a -m "Say where the sunset tour starts"'
S 1475 1802874509 '' 'git status -sb'
H 1476 1802874672 '' 'ed-lista -p "pick Add the sunset tour" "fixup Fix the sunset price" "fixup Fix it again"'
S 1477 1802874835 '' 'cd ../maya'
S 1478 1802874998 '' 'git branch before-squash'
S 1479 1802875161 '' 'git rebase -i main'
S 1480 1802875324 '' 'git log --oneline main..summer'
S 1481 1802875487 '' 'git push --force-with-lease --force-if-includes'
S 1482 1802875650 '' 'cd ../leo'
S 1483 1802875813 '' 'git pull'
S 1484 1802875976 '' 'git status -sb'
S 1485 1802876139 '' 'git log --oneline --no-decorate --graph --all -5'
S 1486 1802876302 '' 'git branch before-merge'
S 1487 1802876465 '' 'git merge -q --no-edit origin/summer'
S 1488 1802876628 '' 'git log --format=%s --graph -6'
S 1489 1802876791 '' 'git reset --keep before-merge'
S 1490 1802876954 '' 'git branch -D before-merge'
S 1491 1802877117 '' 'git status -sb'
S 1492 1802877280 '' 'cd ../maya'
S 1493 1802877443 '' 'git branch squashed'
S 1494 1802877606 '' 'git reset --keep before-squash'
S 1495 1802877769 '' 'git push --force-with-lease --force-if-includes'
S 1496 1802877932 '' 'cd ../leo'
S 1497 1802878095 '' 'git fetch -q'
S 1498 1802878258 '' 'git status -sb'
S 1499 1802878421 '' 'cd ../maya'
S 1500 1802878584 '' 'git fetch -q'
S 1501 1802878747 '' 'git status -sb'
S 1502 1802878910 '' 'git reset --keep squashed'
S 1503 1802879073 '' 'git push -q --force-with-lease --force-if-includes'
S 1504 1802879236 '' 'cd ../leo'
S 1505 1802879399 '' 'git branch before-rebase'
S 1506 1802879562 '' 'git pull -q --rebase'
S 1507 1802879725 '' 'git log --oneline main..summer'
S 1508 1802879888 '' 'git diff before-rebase'
S 1509 1802880051 '' 'git push'
S 1510 1802880214 '' 'cd ../maya'
S 1511 1802880377 '' 'git pull -q'
S 1512 1802880540 '' 'git log --format='"'"'%h %an: %s'"'"' main..summer'
S 1513 1802880703 '' 'cat tours/sunset.txt'
S 1514 1802880866 '' 'git status -sb'
S 1515 1802881029 '' 'git -C ../leo status -sb'
S 1516 1802881192 '' 'cd ~/git-lab'
S 1517 1802881355 '' 'rm -rf maya leo server.git'
S 1518 1802881518 '' ls
S 1519 1802881681 '' 'cd ~/git-lab'
S 1520 1802881844 '' 'git clone -q city-tours ex3'
S 1521 1802882007 '' 'cd ex3'
S 1522 1802882170 '' 'git switch -q -c faq'
S 1523 1802882333 '' 'echo "Can I bring my dog? Yes." > faq.txt'
S 1524 1802882496 '' 'git add faq.txt'
S 1525 1802882659 '' 'git commit -q -m "Add the questions"'
S 1526 1802882822 '' 'echo "Is there parking? Yes, on" > parking.txt'
S 1527 1802882985 '' 'git add parking.txt'
S 1528 1802883148 '' 'git commit -q -m "Add the parking"'
S 1529 1802883311 '' 'echo "Is there a discount? Under 12, half price." >> faq.txt'
S 1530 1802883474 '' 'git commit -q -a -m "More questions"'
S 1531 1802883637 '' 'echo "Mill Street." >> parking.txt'
S 1532 1802883800 '' 'git commit -q -a -m "oops"'
S 1533 1802883963 '' 'cd ~/git-lab'
S 1534 1802884126 '' 'git clone -q city-tours ex4'
S 1535 1802884289 '' 'cd ex4'
S 1536 1802884452 '' 'git switch -q -c prices'
F 1537 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 24
hours: 3
FIN
S 1538 1802884778 '' 'git commit -q -a -m "Raise the castle price to 24"'
S 1539 1802884941 '' 'git switch -q main'
F 1540 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 22
hours: 4
FIN
S 1541 1802885267 '' 'git commit -q -a -m "Make the castle tour an hour longer"'
S 1542 1802885430 '' 'git switch -q prices'
S 1543 1802885593 '' 'cd ~/git-lab'
S 1544 1802885756 '' 'git clone -q --bare city-tours boats.git'
S 1545 1802885919 '' 'git clone -q boats.git ex5'
S 1546 1802886082 '' 'git clone -q boats.git ex5-leo'
S 1547 1802886245 '' 'git -C ex5-leo config user.name "Leo Rivas"'
S 1548 1802886408 '' 'git -C ex5-leo config user.email "leo@example.com"'
S 1549 1802886571 '' 'cd ex5'
S 1550 1802886734 '' 'git switch -q -c boats'
S 1551 1802886897 '' 'echo "Boats: life jackets on bord." > boats.txt'
S 1552 1802887060 '' 'git add boats.txt'
S 1553 1802887223 '' 'git commit -q -m "Add the boat rules"'
S 1554 1802887386 '' 'git push -q -u origin boats'
S 1555 1802887549 '' 'cd ../ex5-leo'
S 1556 1802887712 '' 'git fetch -q'
S 1557 1802887875 '' 'git switch -q boats'
S 1558 1802888038 '' 'echo "Children: with an adult." > children.txt'
S 1559 1802888201 '' 'git add children.txt'
S 1560 1802888364 '' 'git commit -q -m "Add the rules for children"'
S 1561 1802888527 '' 'git push -q'
S 1562 1802888690 '' 'cd ../ex5'
S 1563 1802888853 '' 'echo "Boats: life jackets on board." > boats.txt'
S 1564 1802889016 '' 'git commit -q -a --amend --no-edit'
S 1565 1802889179 '' 'git fetch -q'
S 1566 1802889342 '' 'git push --force-with-lease --no-force-if-includes'
S 1567 1802889505 '' 'mkdir ~/git-lab/ex6'
S 1568 1802889668 '' 'cd ~/git-lab/ex6'
S 1569 1802889831 '' 'git init -q .'
S 1570 1802889994 '' 'git config user.email "maya.torres@home.example"'
S 1571 1802890157 '' 'echo "Tram stop: Old Bridge" > tram.txt'
S 1572 1802890320 '' 'git add tram.txt'
S 1573 1802890483 '' 'git commit -q -m "Add the tram stop" \
--author="Leo Rivas <leo@example.com>"'
S 1574 1802890646 '' 'echo "Bus stop: Main Square" > bus.txt'
S 1575 1802890809 '' 'git add bus.txt'
S 1576 1802890972 '' 'git commit -q -m "Add the bus stop"'
S 1577 1802891135 '' 'echo "Taxi stand: Harbor" > taxi.txt'
S 1578 1802891298 '' 'git add taxi.txt'
S 1579 1802891461 '' 'git commit -q -m "Add the taxi stand"'
F 1580 ../fix-email.sh <<'FIN'
WHO=$(git log -1 --format=%ae)
if [ "$WHO" = "maya.torres@home.example" ]; then
  git commit -q --amend --no-edit --author="$ME"
fi
FIN
H 1581 1802891787 '' 'ed-lista -p "pick Add the questions" "fixup More questions" "pick Add the parking" "fixup oops"'
S 1582 1802891950 '' 'cd ~/git-lab/ex3'
S 1583 1802892113 '' 'git branch before-tidy'
S 1584 1802892276 '' 'git rebase -i main'
S 1585 1802892439 '' 'git log --oneline --stat main..faq'
S 1586 1802892602 '' 'git diff before-tidy'
S 1587 1802892765 '' 'cd ~/git-lab'
S 1588 1802892928 '' 'rm -rf ex3'
S 1589 1802893091 '' 'cd ~/git-lab/ex4'
S 1590 1802893254 '' 'git branch before-rebase'
S 1591 1802893417 '' 'git rebase main'
S 1592 1802893580 '' 'git status --short'
S 1593 1802893743 '' 'cat tours/castle.txt'
F 1594 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 24
hours: 4
FIN
H 1595 1802894069 '' 'ed-mensaje -p ='
S 1596 1802894232 '' 'git add tours/castle.txt'
S 1597 1802894395 '' 'git rebase --continue'
S 1598 1802894558 '' 'git log --oneline --no-decorate --graph -2'
S 1599 1802894721 '' 'git diff main...prices'
S 1600 1802894884 '' 'cd ~/git-lab'
S 1601 1802895047 '' 'rm -rf ex4'
S 1602 1802895210 '' 'cd ~/git-lab/ex5'
S 1603 1802895373 '' 'git log --oneline main..origin/boats'
S 1604 1802895536 '' 'git reflog --no-decorate origin/boats'
S 1605 1802895699 '' 'git branch rescue origin/boats@{1}'
S 1606 1802895862 '' 'git log --format='"'"'%h %an: %s'"'"' main..rescue'
S 1607 1802896025 '' 'git cherry-pick rescue'
S 1608 1802896188 '' 'git log --format='"'"'%h %an: %s'"'"' main..boats'
S 1609 1802896351 '' 'git push -q'
S 1610 1802896514 '' 'ls *.txt'
S 1611 1802896677 '' 'cd ~/git-lab'
S 1612 1802896840 '' 'rm -rf ex5 ex5-leo boats.git'
S 1613 1802897003 '' 'cd ~/git-lab/ex6'
S 1614 1802897166 '' 'git branch before-email'
S 1615 1802897329 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1616 1802897492 '' 'ME="$(git config user.name) <$(git config user.email)>"'
S 1617 1802897655 '' 'export ME'
S 1618 1802897818 '' 'git rebase --root --rebase-merges --no-ff \
--exec "sh ../fix-email.sh"'
S 1619 1802897981 '' 'git log --format='"'"'%ae'"'"' | sort | uniq -c'
S 1620 1802898144 '' 'git log --format='"'"'%ce'"'"' | sort | uniq -c'
S 1621 1802898307 '' 'git diff before-email'
S 1622 1802898470 '' 'git log --format='"'"'%ad %s'"'"' before-email > ../before.txt'
S 1623 1802898633 '' 'git log --format='"'"'%ad %s'"'"' main > ../after.txt'
S 1624 1802898796 '' 'diff ../before.txt ../after.txt'
S 1625 1802898959 '' 'cd ~/git-lab'
S 1626 1802899122 '' 'rm -rf ex6'
S 1627 1802899285 '' 'rm fix-email.sh before.txt after.txt'
S 1628 1802899448 '' ls
H 1629 1802899611 '' 'export GIT_EDITOR="$VIEJO"; unset GIT_SEQUENCE_EDITOR'
S 1630 1803110563 '' 'cd ~/git-lab/city-tours'
S 1631 1803110726 '' 'git log --oneline --no-decorate -S "48 hours"'
S 1632 1803110889 '' 'git show 9cdbc07'
S 1633 1803111052 '' 'git blame --date=short -L 3,4 booking.txt'
S 1634 1803111215 '' 'git blame --date=short tours/harbor.txt'
S 1635 1803111378 '' 'git log --oneline --no-decorate -S "price: 20"'
S 1636 1803111541 '' 'cd ~/git-lab'
F 1637 helpers.sh <<'FIN'
# tour FILE TITLE PRICE HOURS: writes a tour.
tour() {
  echo "title: $2" > "tours/$1.txt"
  echo "price: $3" >> "tours/$1.txt"
  echo "hours: $4" >> "tours/$1.txt"
}
# save MESSAGE: commits everything.
save() { git add . && git commit -q -m "$1"; }
FIN
F 1638 season.sh <<'FIN'
. ../helpers.sh
tour river "River Cruise" 25 1
save "Add the river cruise"
echo "Gift cards: ask at the office." >> booking.txt
save "Add the gift cards"
tour winter "Winter Lights" 16 2
save "Add the winter tour"
tour river "River Cruise" 27 1
save "Raise river to 27"
echo "Parking: Mill Street." >> booking.txt
save "Say where to park"
tour chapel "Chapel and Crypt" 9 1
save "Add the chapel tour"
tour castle "Castle and Gardens" 23 3
save "Raise castle to 23"
tour winter "Winter Lights" 17 2
echo "title: Harbor by Night" > tours/harbor.txt
echo "price: 21" >> tours/harbor.txt
save "Update two prices"
tour chapel "Chapel and Crypt" 10 1
save "Raise chapel to 10"
echo "Audio guide: free." >> booking.txt
save "Add the audio guide"
tour spring "Spring Blossom" 19 2
save "Add the spring tour"
echo "Spring tours start in April." >> booking.txt
save "Say when spring starts"
FIN
S 1639 1803112030 '' 'git clone -q --bare city-tours server.git'
S 1640 1803112193 '' 'git clone -q server.git season'
S 1641 1803112356 '' 'cd season'
S 1642 1803112519 '' pwd
S 1643 1803112682 '' 'sh ../season.sh'
S 1644 1803112845 '' 'git log --oneline --no-decorate -13'
S 1645 1803113008 '' 'cat tours/harbor.txt'
S 1646 1803113171 '' 'git show e1047e7:tours/harbor.txt'
S 1647 1803113334 '' 'git status --short'
S 1648 1803113497 '' 'git bisect start'
S 1649 1803113660 '' 'git bisect bad'
S 1650 1803113823 '' 'git bisect good e1047e7'
S 1651 1803113986 '' 'cat tours/harbor.txt'
S 1652 1803114149 '' 'git bisect good'
S 1653 1803114312 '' 'cat tours/harbor.txt'
S 1654 1803114475 '' 'git bisect bad'
S 1655 1803114638 '' 'cat tours/harbor.txt'
S 1656 1803114801 '' 'git bisect bad'
S 1657 1803114964 '' 'cat tours/harbor.txt'
S 1658 1803115127 '' 'git bisect good'
S 1659 1803115290 '' 'git bisect reset'
F 1660 ../check.sh <<'FIN'
#!/bin/sh
# Checks that every tour has a title, a price, and its hours.
status=0
for file in tours/*.txt; do
  for field in title price hours; do
    if ! grep -q "^$field: [[:alnum:]]" "$file"; then
      echo "$file: missing $field"
      status=1
    fi
  done
done
[ $status -eq 0 ] && echo "All tours are complete."
exit $status
FIN
S 1661 1803115616 '' 'sh ../check.sh'
S 1662 1803115779 '' 'git switch -q --detach e1047e7'
S 1663 1803115942 '' 'sh ../check.sh'
S 1664 1803116105 '' 'git switch -q main'
S 1665 1803116268 '' 'git bisect start main e1047e7'
S 1666 1803116431 '' 'git bisect run sh ../check.sh'
S 1667 1803116594 '' 'git show --stat --format='"'"'%h %an: %s'"'"' bisect/bad'
S 1668 1803116757 '' 'git bisect reset'
S 1669 1803116920 '' 'git tag -a v1.0.0 -m "First brochure" a8740a1'
S 1670 1803117083 '' 'git tag -n'
S 1671 1803117246 '' 'git log --oneline v1.0.0..main'
S 1672 1803117409 '' 'git log --oneline -1 v1.0.0'
S 1673 1803117572 '' 'git describe'
S 1674 1803117735 '' 'git push -q origin main'
S 1675 1803117898 '' 'git push origin v1.0.0'
S 1676 1803118061 '' 'git switch -c fix-1.0 v1.0.0'
S 1677 1803118224 '' 'sh ../check.sh'
F 1678 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 21
hours: 3
FIN
S 1679 1803118550 '' 'sh ../check.sh'
S 1680 1803118713 '' 'git commit -q -a -m "Bring back the harbor hours"'
S 1681 1803118876 '' 'git tag -a v1.0.1 -m "Fix the harbor hours"'
S 1682 1803119039 '' 'git diff v1.0.0 v1.0.1'
S 1683 1803119202 '' 'git switch -q main'
S 1684 1803119365 '' 'git merge -q --no-edit fix-1.0'
S 1685 1803119528 '' 'sh ../check.sh'
S 1686 1803119691 '' 'git log --oneline --graph -5'
S 1687 1803119854 '' 'git push origin main'
S 1688 1803120017 '' 'git push origin v1.0.1'
S 1689 1803120180 '' 'git branch -d fix-1.0'
S 1690 1803120343 '' 'cd ~/git-lab'
S 1691 1803120506 '' 'rm -rf season server.git'
S 1692 1803120669 '' 'rm season.sh'
S 1693 1803120832 '' ls
F 1694 summer.sh <<'FIN'
. ../helpers.sh
tour sunset "Sunset Walk" 20 2
save "Add the sunset walk"
echo "Sunset Walk: bring a jacket." >> booking.txt
save "Say what to bring"
tour bridge "Old Bridge" 10 1
save "Add the bridge tour"
tour castle "Castle and Gardens" 23 3
save "Raise castle to 23"
tour boats "Harbor by Boat" 28 1
save "Add the boat tour"
tour sunset "Sunset Walk" 21 2
echo "title: Old Town Walk" > tours/old-town.txt
echo "Price: 19" >> tours/old-town.txt
echo "hours: 2" >> tours/old-town.txt
save "Set summer prices"
echo "Open on Sundays in August." >> booking.txt
save "Open on Sundays"
echo "title: Old Town Walk" > tours/old-town.txt
echo "Price: 20" >> tours/old-town.txt
echo "hours: 2" >> tours/old-town.txt
save "Raise old town to 20"
echo "Boats: tickets at the pier." >> booking.txt
save "Say where boats leave"
git tag -a v1.0.0 -m "Summer brochure"
tour autumn "Autumn Colors" 18 2
save "Add the autumn tour"
tour boats "Harbor by Boat" 30 1
save "Raise boats to 30"
FIN
H 1695 1803121158 '' 'cd ~/git-lab/city-tours && sh ../summer.sh'
S 1696 1803121321 '' 'cd ~/git-lab/city-tours'
S 1697 1803121484 '' 'git reset --keep origin/main'
S 1698 1803121647 '' 'git tag -d v1.0.0'
S 1699 1803121810 '' 'git status -sb'
S 1700 1803121973 '' 'git tag'
S 1701 1803122136 '' 'cd ~/git-lab'
S 1702 1803122299 '' 'git clone -q --bare city-tours server.git'
S 1703 1803122462 '' 'git clone -q server.git maya'
S 1704 1803122625 '' 'cd maya'
S 1705 1803122788 '' pwd
S 1706 1803122951 '' 'sh ../summer.sh'
S 1707 1803123114 '' 'git push -q origin main v1.0.0'
S 1708 1803123277 '' 'git log --oneline --no-decorate v1.0.0..main'
S 1709 1803123440 '' 'git log --oneline --no-decorate -10 v1.0.0'
S 1710 1803123603 '' 'cd ..'
S 1711 1803123766 '' 'git clone -q server.git leo'
S 1712 1803123929 '' 'cd maya'
S 1713 1803124092 '' 'git switch -q --detach v1.0.0'
S 1714 1803124255 '' 'sh ../check.sh'
S 1715 1803124418 '' 'cat tours/old-town.txt'
S 1716 1803124581 '' 'cat tours/castle.txt'
S 1717 1803124744 '' 'git blame --date=short tours/old-town.txt'
S 1718 1803124907 '' 'git switch -q --detach e1047e7'
S 1719 1803125070 '' 'sh ../check.sh'
S 1720 1803125233 '' 'git bisect start v1.0.0 e1047e7'
S 1721 1803125396 '' 'git bisect run sh ../check.sh'
S 1722 1803125559 '' 'git show --oneline bisect/bad -- tours/old-town.txt'
S 1723 1803125722 '' 'git bisect reset'
S 1724 1803125885 '' 'git switch -q -c fix-1.0 v1.0.0'
F 1725 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 20
hours: 2
FIN
S 1726 1803126211 '' 'sh ../check.sh'
S 1727 1803126374 '' 'git diff --stat'
S 1728 1803126537 '' 'git commit -q -a -m "Fix the old town price field"'
S 1729 1803126700 '' 'git tag -a v1.0.1 -m "Fix the old town price"'
S 1730 1803126863 '' 'git switch -q main'
S 1731 1803127026 '' 'git merge -q --no-edit fix-1.0'
S 1732 1803127189 '' 'sh ../check.sh'
S 1733 1803127352 '' 'cat tours/old-town.txt tours/boats.txt'
S 1734 1803127515 '' 'git push origin main'
S 1735 1803127678 '' 'git push origin v1.0.1'
S 1736 1803127841 '' 'git branch -d fix-1.0'
S 1737 1803128004 '' 'cd ../leo'
S 1738 1803128167 '' 'git fetch'
S 1739 1803128330 '' 'git switch -q --detach v1.0.1'
S 1740 1803128493 '' 'sh ../check.sh'
S 1741 1803128656 '' 'git diff --stat v1.0.0 v1.0.1'
S 1742 1803128819 '' 'git switch -q main'
S 1743 1803128982 '' 'git pull -q'
S 1744 1803129145 '' 'git tag -n'
S 1745 1803129308 '' 'git log --oneline v1.0.0..v1.0.1'
S 1746 1803129471 '' 'git branch --contains v1.0.1'
S 1747 1803129634 '' 'git describe'
S 1748 1803129797 '' 'cd ~/git-lab'
S 1749 1803129960 '' 'rm -rf maya leo server.git'
S 1750 1803130123 '' 'rm summer.sh'
S 1751 1803130286 '' ls
S 1752 1803130449 '' 'cd ~/git-lab/city-tours'
S 1753 1803130612 '' 'git switch -q main'
S 1754 1803130775 '' 'git pull -q'
S 1755 1803130938 '' 'cp ../check.sh .'
S 1756 1803131101 '' 'sh check.sh'
S 1757 1803131264 '' 'git add check.sh'
S 1758 1803131427 '' 'git commit -q -m "Add a check for the tours"'
S 1759 1803131590 '' 'git status -sb'
S 1760 1803131753 '' 'git push -q'
S 1761 1803131916 '' 'git tag -a v1.0.0 -m "First version"'
S 1762 1803132079 '' 'git push origin v1.0.0'
S 1763 1803132242 '' 'git status -sb'
S 1764 1803132405 '' 'cd ~/git-lab'
S 1765 1803132568 '' 'git clone -q city-tours ex3'
S 1766 1803132731 '' 'cd ex3'
S 1767 1803132894 '' 'echo "Children under 6: free." >> booking.txt'
S 1768 1803133057 '' 'git commit -q -a -m "Say what children pay"'
S 1769 1803133220 '' 'echo "Audio guide: 2 a day." >> booking.txt'
S 1770 1803133383 '' 'git commit -q -a -m "Add the audio guide"'
S 1771 1803133546 '' 'grep -v "under 6" booking.txt > new.txt'
S 1772 1803133709 '' 'echo "Gift cards: at the office." >> new.txt'
S 1773 1803133872 '' 'mv new.txt booking.txt'
S 1774 1803134035 '' 'git commit -q -a -m "Add the gift cards"'
S 1775 1803134198 '' 'echo "Parking: Mill Street." >> booking.txt'
S 1776 1803134361 '' 'git commit -q -a -m "Say where to park"'
S 1777 1803134524 '' 'cd ~/git-lab'
S 1778 1803134687 '' 'git clone -q --bare city-tours shop.git'
S 1779 1803134850 '' 'git clone -q shop.git ex4'
S 1780 1803135013 '' 'cd ex4'
S 1781 1803135176 '' '. ../helpers.sh'
S 1782 1803135339 '' 'tour bridge "Old Bridge" 10 1'
S 1783 1803135502 '' 'save "Add the bridge tour"'
S 1784 1803135665 '' 'git tag -a v1.8.0 -m "Bridge and river tours"'
S 1785 1803135828 '' 'tour river "River Cruise" 25 1'
S 1786 1803135991 '' 'save "Add the river cruise"'
S 1787 1803136154 '' 'git push -q'
S 1788 1803136317 '' 'cd ~/git-lab'
S 1789 1803136480 '' 'git clone -q city-tours ex5'
S 1790 1803136643 '' 'cd ex5'
S 1791 1803136806 '' '. ../helpers.sh'
S 1792 1803136969 '' 'tour bridge "Old Bridge" 10 1'
S 1793 1803137132 '' 'save "Add the bridge tour"'
S 1794 1803137295 '' 'git mv tours walks'
S 1795 1803137458 '' 'save "Rename the folder"'
S 1796 1803137621 '' 'echo "Pets welcome." >> booking.txt'
S 1797 1803137784 '' 'save "Welcome pets"'
S 1798 1803137947 '' 'echo "Gift cards: at the office." >> booking.txt'
S 1799 1803138110 '' 'save "Add the gift cards"'
S 1800 1803138273 '' 'git mv walks tours'
S 1801 1803138436 '' 'save "Undo the new name"'
S 1802 1803138599 '' 'tour river "River Cruise" 25 ""'
S 1803 1803138762 '' 'save "Add the river cruise"'
S 1804 1803138925 '' 'echo "Parking: Mill Street." >> booking.txt'
S 1805 1803139088 '' 'save "Say where to park"'
S 1806 1803139251 '' 'cd ~/git-lab'
S 1807 1803139414 '' 'git clone -q city-tours ex6'
S 1808 1803139577 '' 'cd ex6'
S 1809 1803139740 '' '. ../helpers.sh'
S 1810 1803139903 '' 'tour bridge "Old Bridge" 100 1'
S 1811 1803140066 '' 'save "Add the bridge tour"'
S 1812 1803140229 '' 'git tag -a v1.8.0 -m "Bridge tour"'
S 1813 1803140392 '' 'tour spring "Spring Blossom" 19 2'
S 1814 1803140555 '' 'save "Add the spring tour"'
S 1815 1803140718 '' 'tour bridge "Old Bridge" 10 1'
S 1816 1803140881 '' 'save "Fix the bridge price"'
S 1817 1803141044 '' 'echo "Spring tours start in April." >> booking.txt'
S 1818 1803141207 '' 'save "Say when spring starts"'
S 1819 1803141370 '' 'cd ~/git-lab/ex3'
S 1820 1803141533 '' 'git log --oneline --no-decorate -S "under 6"'
S 1821 1803141696 '' 'git show --format='"'"'%h %an: %s'"'"' 3fa2f01'
S 1822 1803141859 '' 'echo "Children under 6: free." >> booking.txt'
S 1823 1803142022 '' 'git commit -q -a -m "Say again what children pay"'
S 1824 1803142185 '' 'git show --stat --format=%s'
S 1825 1803142348 '' 'cd ~/git-lab'
S 1826 1803142511 '' 'rm -rf ex3'
S 1827 1803142674 '' 'cd ~/git-lab/ex4'
S 1828 1803142837 '' 'git --git-dir=../shop.git tag'
S 1829 1803143000 '' 'git log --oneline --no-decorate v1.8.0..main'
S 1830 1803143163 '' 'git tag -d v1.8.0'
S 1831 1803143326 '' 'git tag -a v1.8.0 -m "Bridge and river tours"'
S 1832 1803143489 '' 'git log --oneline v1.8.0..main'
S 1833 1803143652 '' 'git push origin v1.8.0'
S 1834 1803143815 '' 'cd ~/git-lab'
S 1835 1803143978 '' 'rm -rf ex4 shop.git'
S 1836 1803144141 '' 'cd ~/git-lab/ex5'
S 1837 1803144304 '' 'git bisect start main v1.0.0'
S 1838 1803144467 '' 'git bisect run sh ../check.sh'
S 1839 1803144630 '' 'git show -s --format='"'"'%h %s'"'"' bisect/bad'
S 1840 1803144793 '' 'git bisect reset'
F 1841 ../try.sh <<'FIN'
[ -d tours ] || exit 125
sh ../check.sh
FIN
S 1842 1803145119 '' 'git bisect start main v1.0.0'
S 1843 1803145282 '' 'git bisect run sh ../try.sh'
S 1844 1803145445 '' 'git show -s --format='"'"'%h %s'"'"' bisect/bad'
S 1845 1803145608 '' 'git bisect reset'
S 1846 1803145771 '' 'cat tours/river.txt'
S 1847 1803145934 '' 'cd ~/git-lab'
S 1848 1803146097 '' 'rm -rf ex5'
S 1849 1803146260 '' 'rm try.sh'
S 1850 1803146423 '' 'cd ~/git-lab/ex6'
S 1851 1803146586 '' 'git log --oneline --no-decorate v1.8.0..main'
S 1852 1803146749 '' 'git switch -q -c fix-1.8 v1.8.0'
S 1853 1803146912 '' 'git cherry-pick a15523a'
S 1854 1803147075 '' 'git tag -a v1.8.1 -m "Fix the bridge price"'
S 1855 1803147238 '' 'git diff --stat v1.8.0 v1.8.1'
S 1856 1803147401 '' 'git switch -q main'
S 1857 1803147564 '' 'git diff v1.8.1 main -- tours/bridge.txt'
S 1858 1803147727 '' 'git branch -d fix-1.8'
S 1859 1803147890 '' 'git branch -D fix-1.8'
S 1860 1803148053 '' 'cd ~/git-lab'
S 1861 1803148216 '' 'rm -rf ex6'
S 1862 1803369763 '' 'cd ~/git-lab'
S 1863 1803369926 '' 'git clone -q city-tours leak'
S 1864 1803370089 '' 'cd leak'
S 1865 1803370252 '' 'echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env'
S 1866 1803370415 '' 'git add .'
S 1867 1803370578 '' 'git commit -q -m "Publish the prices online"'
S 1868 1803370741 '' 'git rm -q .env'
S 1869 1803370904 '' 'git commit -q -m "Drop the token"'
S 1870 1803371067 '' 'ls -A'
S 1871 1803371230 '' 'git log --oneline --no-decorate -S "FAKE-TOKEN"'
S 1872 1803371393 '' 'git show 8d57eb1:.env'
S 1873 1803371556 '' 'git reset --keep origin/main'
S 1874 1803371719 '' 'echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env'
S 1875 1803371882 '' 'echo "Prices online: updated daily." >> booking.txt'
S 1876 1803372045 '' 'git add .'
S 1877 1803372208 '' 'git commit -q -m "Say where the prices are"'
S 1878 1803372371 '' 'git rm -q --cached .env'
S 1879 1803372534 '' 'echo ".env" >> .gitignore'
S 1880 1803372697 '' 'git add .gitignore'
S 1881 1803372860 '' 'git commit -q --amend --no-edit'
S 1882 1803373023 '' 'git show --stat --format=%s'
S 1883 1803373186 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 1884 1803373349 '' 'git show HEAD@{1}:.env'
S 1885 1803373512 '' pwd
S 1886 1803373675 '' 'git stash list'
S 1887 1803373838 '' 'git reflog expire --expire=now --all'
S 1888 1803374001 '' 'git gc -q --prune=now'
S 1889 1803374164 '' 'git reflog'
S 1890 1803374327 '' 'cd ~/git-lab'
S 1891 1803374490 '' 'rm -rf leak'
S 1892 1803374653 '' 'git filter-repo -h | grep sdr'
S 1893 1803374816 '' 'cd ~/git-lab'
S 1894 1803374979 '' 'git clone -q --bare city-tours old.git'
S 1895 1803375142 '' 'git clone -q old.git spill'
S 1896 1803375305 '' 'cd spill'
S 1897 1803375468 '' 'echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env'
S 1898 1803375631 '' 'git add -f .env'
S 1899 1803375794 '' 'git commit -q -m "Publish the prices online"'
S 1900 1803375957 '' 'git tag -a v1.9.0 -m "Prices online"'
S 1901 1803376120 '' 'echo "Key: FAKE-TOKEN-DO-NOT-USE-0000" >> README.md'
S 1902 1803376283 '' 'git commit -q -a -m "Explain the settings"'
S 1903 1803376446 '' 'git push -q origin main v1.9.0'
S 1904 1803376609 '' 'cd ..'
S 1905 1803376772 '' 'echo "FAKE-TOKEN-DO-NOT-USE-0000==>REMOVED" > secrets.txt'
S 1906 1803376935 '' 'git clone -q --no-local old.git clean'
S 1907 1803377098 '' 'cd clean'
S 1908 1803377261 '' pwd
S 1909 1803377424 '' 'git filter-repo --sensitive-data-removal \
    --replace-text ../secrets.txt'
S 1910 1803377587 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 1911 1803377750 '' 'git show v1.9.0:.env'
S 1912 1803377913 '' 'tail -n 1 README.md'
S 1913 1803378076 '' 'git push --force --mirror origin'
S 1914 1803378239 '' 'cd ~/git-lab'
S 1915 1803378402 '' 'rm secrets.txt'
S 1916 1803378565 '' 'rm -rf old.git spill clean'
S 1917 1803378728 '' 'cd ~/git-lab'
F 1918 pre-commit <<'FIN'
#!/bin/sh
# Stops a commit that adds something that looks like a secret.
name='(token|password|secret|api[_-]?key)[a-z_]*"?'
if git diff --cached -U0 |
  grep -i -E "^[+].*$name *[=:] *[^ ]{8,}"; then
  echo "This looks like a secret. Nothing was committed."
  exit 1
fi
FIN
S 1919 1803379054 '' 'git clone -q city-tours brake'
S 1920 1803379217 '' 'cd brake'
S 1921 1803379380 '' 'cp ../pre-commit .git/hooks/'
S 1922 1803379543 '' 'chmod +x .git/hooks/pre-commit'
S 1923 1803379706 '' 'echo "api_token: FAKE-TOKEN-DO-NOT-USE-0000" > web.txt'
S 1924 1803379869 '' 'git add web.txt'
S 1925 1803380032 '' 'git commit -m "Add the web settings"'
S 1926 1803380195 '' 'git log --oneline --no-decorate -1'
S 1927 1803380358 '' 'echo "api_token:" > web.txt'
S 1928 1803380521 '' 'git add web.txt'
S 1929 1803380684 '' 'git commit -q -m "Add the web settings"'
S 1930 1803380847 '' 'git log --oneline --no-decorate -1'
S 1931 1803381010 '' 'cd ~/git-lab'
S 1932 1803381173 '' 'rm -rf brake'
S 1933 1803381336 '' 'git init -q signed'
S 1934 1803381499 '' 'cd signed'
S 1935 1803381662 '' 'echo "Refunds: 10 days." > policy.txt'
S 1936 1803381825 '' 'git add .'
S 1937 1803381988 '' 'git commit -q -m "Set the refund policy"'
S 1938 1803382151 '' 'echo "Refunds: never." > policy.txt'
S 1939 1803382314 '' 'git -c user.name="Leo Rivas" \
    -c user.email="leo@example.com" \
    commit -q -a -m "Change the refund policy"'
S 1940 1803382477 '' 'git log --format='"'"'%an <%ae>: %s'"'"''
S 1941 1803382640 '' 'git config gpg.format ssh'
S 1942 1803382803 '' 'git config user.signingKey ~/.ssh/id_ed25519.pub'
S 1943 1803382966 '' 'echo "Refunds: 10 days." > policy.txt'
S 1944 1803383129 '' 'git commit -q -a -S -m "Restore the refund policy"'
S 1945 1803383292 '' 'echo "maya@example.com $(cat ~/.ssh/id_ed25519.pub)" \
    > ~/.ssh/allowed_signers'
S 1946 1803383455 '' 'git config gpg.ssh.allowedSignersFile \
    ~/.ssh/allowed_signers'
S 1947 1803383618 '' 'git log --format='"'"'%G?  %an: %s'"'"''
S 1948 1803383781 '' 'git verify-commit HEAD'
S 1949 1803383944 '' 'cd ~/git-lab'
S 1950 1803384107 '' 'rm -rf signed'
S 1951 1803384270 '' 'cd ~/git-lab'
S 1952 1803384433 '' 'git clone -q --bare city-tours server.git'
S 1953 1803384596 '' 'git clone -q server.git maya'
S 1954 1803384759 '' 'cd maya'
S 1955 1803384922 '' pwd
S 1956 1803385085 '' '. ../helpers.sh'
S 1957 1803385248 '' 'tour museum "Museum by Night" 15 2'
S 1958 1803385411 '' 'echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env'
S 1959 1803385574 '' 'save "Add the museum tour"'
S 1960 1803385737 '' 'echo "Museum: meet at the ticket desk." >> booking.txt'
S 1961 1803385900 '' 'save "Say where the museum tour meets"'
S 1962 1803386063 '' 'git tag -a v1.1.0 -m "Museum tour"'
S 1963 1803386226 '' 'tour bridge "Old Bridge" 10 1'
S 1964 1803386389 '' 'save "Add the bridge tour"'
S 1965 1803386552 '' 'git push -q origin main v1.1.0'
S 1966 1803386715 '' 'cd ..'
S 1967 1803386878 '' 'git clone -q server.git leo'
S 1968 1803387041 '' 'cd maya'
S 1969 1803387204 '' 'git rm -q .env'
S 1970 1803387367 '' 'echo ".env" >> .gitignore'
S 1971 1803387530 '' 'git add .gitignore'
S 1972 1803387693 '' 'git commit -q -m "Drop the token"'
S 1973 1803387856 '' 'git push -q'
S 1974 1803388019 '' 'ls -A'
S 1975 1803388182 '' 'cd ../leo'
S 1976 1803388345 '' 'git pull -q'
S 1977 1803388508 '' 'git show v1.1.0:.env'
S 1978 1803388671 '' 'cd ../maya'
S 1979 1803388834 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 1980 1803388997 '' 'git branch -a --contains 86d58f4'
S 1981 1803389160 '' 'git tag --contains 86d58f4'
H 1982 1803389323 '' 'export VIEJO="$GIT_EDITOR"; export GIT_SEQUENCE_EDITOR=ed-lista GIT_EDITOR=ed-mensaje'
H 1983 1803389486 '' 'ed-lista -p "pick Add the museum tour" "fixup Drop the token" "pick Say where the museum tour meets" "pick Add the bridge tour"'
S 1984 1803389649 '' 'git fetch'
S 1985 1803389812 '' 'git status -sb'
S 1986 1803389975 '' 'git branch before-clean'
S 1987 1803390138 '' 'git rebase -i v1.0.0'
S 1988 1803390301 '' 'git diff before-clean'
S 1989 1803390464 '' 'git log --oneline --no-decorate -4'
S 1990 1803390627 '' 'git log --oneline -S "FAKE-TOKEN" main'
S 1991 1803390790 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 1992 1803390953 '' 'git tag -f -a v1.1.0 -m "Museum tour" \
    029afaa'
S 1993 1803391116 '' 'git show v1.1.0:.env'
S 1994 1803391279 '' 'git push --force-with-lease --force-if-includes \
    origin main'
S 1995 1803391442 '' 'git push --force origin v1.1.0'
S 1996 1803391605 '' 'git branch -D before-clean'
S 1997 1803391768 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 1998 1803391931 '' 'git --git-dir=../server.git \
    show 86d58f4:.env'
S 1999 1803392094 '' 'cd ../leo'
S 2000 1803392257 '' 'git fetch'
S 2001 1803392420 '' 'git show v1.1.0:.env'
S 2002 1803392583 '' 'cd ~/git-lab'
S 2003 1803392746 '' 'rm -rf leo'
S 2004 1803392909 '' 'git clone -q server.git leo'
S 2005 1803393072 '' 'cd leo'
S 2006 1803393235 '' 'git log --all --oneline -S "FAKE-TOKEN"'
S 2007 1803393398 '' 'git show v1.1.0:.env'
S 2008 1803393561 '' 'cd ../maya'
S 2009 1803393724 '' 'echo "API_TOKEN=FAKE-NEW-TOKEN-NOT-REAL-1111" > .env'
S 2010 1803393887 '' 'git status --short'
S 2011 1803394050 '' 'cp ../pre-commit .git/hooks/'
S 2012 1803394213 '' 'chmod +x .git/hooks/pre-commit'
S 2013 1803394376 '' 'echo "token: FAKE-NEW-TOKEN-NOT-REAL-1111" >> booking.txt'
S 2014 1803394539 '' 'git commit -a -m "Explain how to publish"'
S 2015 1803394702 '' 'git restore booking.txt'
S 2016 1803394865 '' 'git --git-dir=../server.git log --oneline \
    --no-decorate v1.0.0..main'
S 2017 1803395028 '' 'git --git-dir=../server.git log --all --oneline \
    -S "FAKE-TOKEN"'
S 2018 1803395191 '' 'git status -sb'
S 2019 1803395354 '' 'cat .env'
S 2020 1803395517 '' 'cd ~/git-lab'
S 2021 1803395680 '' 'rm -rf maya leo server.git'
S 2022 1803395843 '' ls
S 2023 1803396006 '' 'cd ~/git-lab/city-tours'
S 2024 1803396169 '' 'git switch -q main'
S 2025 1803396332 '' 'git pull -q'
S 2026 1803396495 '' 'cp ../pre-commit .git/hooks/'
S 2027 1803396658 '' 'chmod +x .git/hooks/pre-commit'
S 2028 1803396821 '' 'echo ".env" >> .gitignore'
S 2029 1803396984 '' 'git check-ignore .env'
S 2030 1803397147 '' 'git commit -q -a -m "Ignore the file with the secrets"'
S 2031 1803397310 '' 'git status -sb'
S 2032 1803397473 '' 'git push -q'
H 2033 1803397636 '' 'gh-rule on'
S 2034 1803397799 '' 'git commit -q --allow-empty -m "Test the rule"'
S 2035 1803397962 '' 'git push'
S 2036 1803398125 '' 'git reset --keep origin/main'
S 2037 1803398288 '' 'git status -sb'
S 2038 1803398451 '' 'cd ~/git-lab'
S 2039 1803398614 '' 'git clone -q city-tours ex3'
S 2040 1803398777 '' 'cd ex3'
S 2041 1803398940 '' '. ../helpers.sh'
S 2042 1803399103 '' 'tour chapel "Chapel and Crypt" 9 1'
S 2043 1803399266 '' 'echo "API_PASSWORD=FAKE-PASSWORD-0000" > .env'
S 2044 1803399429 '' 'git add -f .'
S 2045 1803399592 '' 'git commit -q -m "Add the chapel tour"'
S 2046 1803399755 '' 'echo "Chapel: closed on Mondays." >> booking.txt'
S 2047 1803399918 '' 'git commit -q -a -m "Say when the chapel closes"'
S 2048 1803400081 '' 'tour chapel "Chapel and Crypt" 10 1'
S 2049 1803400244 '' 'git commit -q -a -m "Raise chapel to 10"'
S 2050 1803400407 '' 'cd ~/git-lab'
S 2051 1803400570 '' 'git clone -q --bare city-tours team.git'
S 2052 1803400733 '' 'git clone -q team.git ex4'
S 2053 1803400896 '' 'cd ~/git-lab'
S 2054 1803401059 '' 'ssh-keygen -q -t ed25519 -N "" -C "visitor" -f visitor'
S 2055 1803401222 '' 'git init -q ex5'
S 2056 1803401385 '' 'cd ex5'
S 2057 1803401548 '' 'git config commit.gpgSign false'
S 2058 1803401711 '' 'git config gpg.format ssh'
S 2059 1803401874 '' 'git config user.signingKey ~/.ssh/id_ed25519.pub'
S 2060 1803402037 '' 'git config gpg.ssh.allowedSignersFile \
    ~/.ssh/allowed_signers'
S 2061 1803402200 '' 'git commit -q --allow-empty -S -m "Open the season"'
S 2062 1803402363 '' 'git commit -q --allow-empty -m "Cancel the season"'
S 2063 1803402526 '' 'git config user.signingKey ~/git-lab/visitor.pub'
S 2064 1803402689 '' 'git commit -q --allow-empty -S -m "Give free tickets"'
S 2065 1803402852 '' 'git config user.signingKey ~/.ssh/id_ed25519.pub'
S 2066 1803403015 '' 'git -c user.name="Leo Rivas" \
    commit -q --allow-empty -S -m "Close on Mondays"'
S 2067 1803403178 '' 'cd ~/git-lab'
S 2068 1803403341 '' 'git clone -q --bare city-tours club.git'
S 2069 1803403504 '' 'git clone -q club.git ex6'
S 2070 1803403667 '' 'cd ex6'
S 2071 1803403830 '' 'echo "Ana 555-0199, Tom 555-0188" > clients.txt'
S 2072 1803403993 '' 'git add .'
S 2073 1803404156 '' 'git commit -q -m "Add the client phones"'
S 2074 1803404319 '' 'git push -q'
S 2075 1803404482 '' 'cd ..'
S 2076 1803404645 '' 'git clone -q club.git ex6-leo'
S 2077 1803404808 '' 'git -C ex6-leo config user.name "Leo Rivas"'
S 2078 1803404971 '' 'git -C ex6-leo config user.email "leo@example.com"'
S 2079 1803405134 '' 'cd ex6'
S 2080 1803405297 '' 'git reset -q --keep origin/main~1'
S 2081 1803405460 '' 'echo "Gift cards: at the office." >> booking.txt'
S 2082 1803405623 '' 'git commit -q -a -m "Add the gift cards"'
S 2083 1803405786 '' 'git push -q --force origin main'
S 2084 1803405949 '' 'cd ../ex6-leo'
S 2085 1803406112 '' 'echo "Groups: call the office." > groups.txt'
S 2086 1803406275 '' 'git add .'
S 2087 1803406438 '' 'git commit -q -m "Say how groups can book"'
S 2088 1803406601 '' 'git fetch -q'
S 2089 1803406764 '' 'git merge -q --no-edit origin/main'
S 2090 1803406927 '' 'git push -q'
H 2091 1803407090 '' 'ed-lista -p "edit Add the chapel tour" "pick Say when the chapel closes" "pick Raise chapel to 10"'
S 2092 1803407253 '' 'cd ~/git-lab/ex3'
S 2093 1803407416 '' 'git status --short'
S 2094 1803407579 '' 'git branch before-clean'
S 2095 1803407742 '' 'git rebase -i origin/main'
S 2096 1803407905 '' 'git rm -q --cached .env'
S 2097 1803408068 '' 'git commit -q --amend --no-edit'
S 2098 1803408231 '' 'git rebase --continue'
S 2099 1803408394 '' 'git log --oneline --no-decorate -S "FAKE-PASSWORD"'
S 2100 1803408557 '' 'git diff --stat before-clean'
S 2101 1803408720 '' 'cat .env'
S 2102 1803408883 '' 'git branch -D before-clean'
S 2103 1803409046 '' 'cd ~/git-lab'
S 2104 1803409209 '' 'rm -rf ex3'
S 2105 1803409372 '' 'cd ~/git-lab/ex4'
S 2106 1803409535 '' 'mkdir hooks'
S 2107 1803409698 '' 'cp ../pre-commit hooks/'
S 2108 1803409861 '' 'chmod +x hooks/pre-commit'
S 2109 1803410024 '' 'git add --chmod=+x hooks/pre-commit'
S 2110 1803410187 '' 'git commit -q -m "Share the check for secrets"'
S 2111 1803410350 '' 'git push -q'
S 2112 1803410513 '' 'cd ..'
S 2113 1803410676 '' 'git clone -q team.git ex4-leo'
S 2114 1803410839 '' 'cd ex4-leo'
S 2115 1803411002 '' 'echo "password: FAKE-PASSWORD-0000" > door.txt'
S 2116 1803411165 '' 'git add door.txt'
S 2117 1803411328 '' 'git commit -q -m "Say how to open the door"'
S 2118 1803411491 '' 'git log --oneline --no-decorate -1'
S 2119 1803411654 '' 'git reset -q HEAD~1'
S 2120 1803411817 '' 'git config core.hooksPath hooks'
S 2121 1803411980 '' 'git add door.txt'
S 2122 1803412143 '' 'git commit -q -m "Say how to open the door"'
S 2123 1803412306 '' 'cd ~/git-lab'
S 2124 1803412469 '' 'rm -rf ex4 ex4-leo team.git'
S 2125 1803412632 '' 'cd ~/git-lab/ex5'
S 2126 1803412795 '' 'git log --format='"'"'%G?  %an: %s'"'"''
S 2127 1803412958 '' 'git log --format='"'"'%G?  %GS: %s'"'"''
S 2128 1803413121 '' 'git commit -q --amend --allow-empty --no-edit'
S 2129 1803413284 '' 'git log -1 --format='"'"'%G?  %an: %s'"'"''
S 2130 1803413447 '' 'cd ~/git-lab'
S 2131 1803413610 '' 'rm -rf ex5'
S 2132 1803413773 '' 'rm visitor visitor.pub'
S 2133 1803413936 '' 'cd ~/git-lab/ex6'
S 2134 1803414099 '' 'git fetch -q'
S 2135 1803414262 '' 'git log --format='"'"'%h %an: %s'"'"' main..origin/main'
S 2136 1803414425 '' 'git cherry-pick 26e4b03'
S 2137 1803414588 '' 'git log --oneline -S "555-0199" main'
S 2138 1803414751 '' 'git push --force-with-lease=main:c15cef8 \
    origin main'
S 2139 1803414914 '' 'git log --all --oneline -S "555-0199"'
S 2140 1803415077 '' 'cd ~/git-lab'
S 2141 1803415240 '' 'rm -rf ex6 ex6-leo club.git'
H 2142 1803415403 '' 'export GIT_EDITOR="$VIEJO"; unset GIT_SEQUENCE_EDITOR'
S 2143 1803974563 '' 'cd ~/git-lab'
F 2144 check.sh <<'FIN'
#!/bin/sh
# Checks that every tour has a title, a price, and its hours.
# It also looks for conflict markers that someone left behind.
status=0
for file in tours/*.txt; do
  for field in title price hours; do
    if ! grep -q "^$field: [[:alnum:]]" "$file"; then
      echo "$file: missing $field"
      status=1
    fi
  done
done
if git grep -n -E '^(<<<<<<<|>>>>>>>) '; then
  echo "Conflict markers left in these lines."
  status=1
fi
[ $status -eq 0 ] && echo "All tours are complete."
exit $status
FIN
S 2145 1803974889 '' 'git clone -q city-tours trial'
S 2146 1803975052 '' 'cd trial'
S 2147 1803975215 '' 'sh ../check.sh'
S 2148 1803975378 '' 'echo "<<<<<<< HEAD" >> booking.txt'
S 2149 1803975541 '' 'sh ../check.sh'
S 2150 1803975704 '' 'git restore booking.txt'
S 2151 1803975867 '' 'cd ~/git-lab'
F 2152 check.yml <<'FIN'
name: Check tours

on:
  pull_request:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  check:
    runs-on: ubuntu-latest
    timeout-minutes: 5
    steps:
      - uses: actions/checkout@v7
      - name: Check every tour
        run: sh check.sh
FIN
S 2153 1803976193 '' 'grep -c "$(printf '"'"'\t'"'"')" check.yml'
S 2154 1803976356 '' 'git clone -q trial fresh'
S 2155 1803976519 '' 'cd fresh'
S 2156 1803976682 '' 'sh check.sh'
S 2157 1803976845 '' 'cd ..'
S 2158 1803977008 '' 'rm -rf fresh trial'
S 2159 1803977171 '' 'cd ~/git-lab/city-tours'
S 2160 1803977334 '' 'git switch -q main'
S 2161 1803977497 '' 'git pull -q'
S 2162 1803977660 '' 'git status -sb'
S 2163 1803977823 '' 'git switch -c checks'
S 2164 1803977986 '' 'cp ../check.sh .'
S 2165 1803978149 '' 'sh check.sh'
S 2166 1803978312 '' 'git commit -q -a -m "Look for conflict markers"'
S 2167 1803978475 '' 'mkdir -p .github/workflows'
S 2168 1803978638 '' 'cp ../check.yml .github/workflows/'
S 2169 1803978801 '' 'git add .github'
S 2170 1803978964 '' 'git commit -q -m "Check the tours on GitHub"'
S 2171 1803979127 '' 'git diff --stat main..'
S 2172 1803979290 '' 'git push -q -u origin checks'
H 2173 1803979453 '' 'gh-pr 4 checks'
H 2174 1803979616 '' 'gh-merge 4 checks "Check the tours on GitHub"'
S 2175 1803979779 '' 'git switch -q main'
S 2176 1803979942 '' 'git pull -q --prune'
S 2177 1803980105 '' 'git branch -d checks'
S 2178 1803980268 '' 'git switch -q -c lighthouse'
F 2179 tours/lighthouse.txt <<'FIN'
title: Lighthouse at Dusk
price: 14
FIN
S 2180 1803980594 '' 'git add tours/lighthouse.txt'
S 2181 1803980757 '' 'git commit -q -m "Add the lighthouse tour"'
S 2182 1803980920 '' 'git push -q -u origin lighthouse'
H 2183 1803981083 '' 'gh-pr 5 lighthouse'
S 2184 1803981246 '' 'sh check.sh'
F 2185 tours/lighthouse.txt <<'FIN'
title: Lighthouse at Dusk
price: 14
hours: 2
FIN
S 2186 1803981572 '' 'sh check.sh'
S 2187 1803981735 '' 'git commit -q -a -m "Say how long the lighthouse takes"'
S 2188 1803981898 '' 'git push -q'
H 2189 1803982061 '' 'gh-merge 5 lighthouse "Add the lighthouse tour"'
S 2190 1803982224 '' 'git switch -q main'
S 2191 1803982387 '' 'git pull -q --prune'
S 2192 1803982550 '' 'git branch -d lighthouse'
S 2193 1803982713 '' 'git switch -q -c broken'
S 2194 1803982876 '' 'printf '"'"'\tretries: 3\n'"'"' >> .github/workflows/check.yml'
S 2195 1803983039 '' 'tail -n 2 .github/workflows/check.yml'
S 2196 1803983202 '' 'git commit -q -a -m "Break the workflow on purpose"'
S 2197 1803983365 '' 'git push -q -u origin broken'
H 2198 1803983528 '' 'gh-pr 6 broken'
S 2199 1803983691 '' 'git revert --no-edit HEAD'
S 2200 1803983854 '' 'git diff main'
S 2201 1803984017 '' 'git push -q'
H 2202 1803984180 '' 'gh-close 6 broken'
S 2203 1803984343 '' 'git switch -q main'
S 2204 1803984506 '' 'git fetch -q --prune'
S 2205 1803984669 '' 'git branch -D broken'
S 2206 1803984832 '' 'git status -sb'
S 2207 1803984995 '' 'git log --oneline --graph --no-decorate -7'
S 2208 1803985158 '' 'git ls-files .github tours'
S 2209 1803985321 '' 'sh check.sh'
S 2210 1803985484 '' 'cd ~/git-lab'
S 2211 1803985647 '' 'git clone -q city-tours ex4'
S 2212 1803985810 '' 'cd ex4'
S 2213 1803985973 '' 'git switch -q -c office'
S 2214 1803986136 '' 'echo '"'"'grep -q "Phone: " booking.txt'"'"' > office.sh'
S 2215 1803986299 '' 'echo '"'"'sh check.sh && sh office.sh'"'"' > check-all.sh'
S 2216 1803986462 '' 'git add check-all.sh'
S 2217 1803986625 '' 'git commit -q -m "Check the office data too"'
S 2218 1803986788 '' 'sh check-all.sh'
S 2219 1803986951 '' 'cd ~/git-lab'
S 2220 1803987114 '' 'git clone -q city-tours ex5'
S 2221 1803987277 '' 'cd ex5'
S 2222 1803987440 '' 'git switch -q -c starts'
F 2223 starts.sh <<'FIN'
#!/bin/sh
# Checks that every tour says where it starts.
status=0
for file in tours/*.txt; do
  if ! grep -q "^start: " "$file"; then
    echo "$file: missing start"
    status=1
  fi
done
exit $status
FIN
S 2224 1803987766 '' 'for f in tours/*.txt; do echo "start: Old Square" >> $f; done'
S 2225 1803987929 '' 'git add .'
S 2226 1803988092 '' 'git commit -q -m "Ask every tour for its start"'
S 2227 1803988255 '' 'git switch -q -c river main'
F 2228 tours/river.txt <<'FIN'
title: River Cruise
price: 25
hours: 1
FIN
S 2229 1803988581 '' 'git add .'
S 2230 1803988744 '' 'git commit -q -m "Add the river tour"'
S 2231 1803988907 '' 'cd ~/git-lab'
S 2232 1803989070 '' 'git clone -q city-tours ex6'
S 2233 1803989233 '' 'cd ex6'
S 2234 1803989396 '' 'git switch -q -c prices'
S 2235 1803989559 '' 'cd ~/git-lab/ex4'
S 2236 1803989722 '' 'git status --short'
S 2237 1803989885 '' 'cd ~/git-lab'
S 2238 1803990048 '' 'git clone -q ex4 ex4-fresh'
S 2239 1803990211 '' 'cd ex4-fresh'
S 2240 1803990374 '' 'sh check-all.sh'
S 2241 1803990537 '' 'cd ../ex4'
S 2242 1803990700 '' 'git add office.sh'
S 2243 1803990863 '' 'git commit -q -m "Add the office check"'
S 2244 1803991026 '' 'cd ..'
S 2245 1803991189 '' 'rm -rf ex4-fresh'
S 2246 1803991352 '' 'git clone -q ex4 ex4-fresh'
S 2247 1803991515 '' 'cd ex4-fresh'
S 2248 1803991678 '' 'sh check-all.sh'
S 2249 1803991841 '' 'cd ~/git-lab'
S 2250 1803992004 '' 'rm -rf ex4 ex4-fresh'
S 2251 1803992167 '' 'cd ~/git-lab/ex5'
S 2252 1803992330 '' 'sh check.sh'
S 2253 1803992493 '' 'git switch -q starts'
S 2254 1803992656 '' 'sh check.sh && sh starts.sh'
S 2255 1803992819 '' 'git switch -q --detach main'
S 2256 1803992982 '' 'git merge -q starts'
S 2257 1803993145 '' 'git merge -q --no-edit river'
S 2258 1803993308 '' 'sh check.sh && sh starts.sh'
S 2259 1803993471 '' 'cd ~/git-lab'
S 2260 1803993634 '' 'rm -rf ex5'
S 2261 1803993797 '' 'cd ~/git-lab/ex6'
F 2262 prices.sh <<'FIN'
#!/bin/sh
# Checks that every price is a whole number.
if grep '^price: ' tours/*.txt | grep -v ': [0-9][0-9]*$'; then
  echo "These prices are not whole numbers."
  exit 1
fi
echo "All prices are numbers."
FIN
S 2263 1803994123 '' 'sh prices.sh'
S 2264 1803994286 '' 'echo "price: 25 euros" > tours/river.txt'
S 2265 1803994449 '' 'sh prices.sh'
S 2266 1803994612 '' 'rm tours/river.txt'
S 2267 1803994775 '' 'cd ~/git-lab'
S 2268 1803994938 '' 'rm -rf ex6'
S 2269 1804579363 '' 'cd ~/git-lab'
S 2270 1804579526 '' 'git clone -q city-tours page'
S 2271 1804579689 '' 'cd page'
S 2272 1804579852 '' 'git describe'
S 2273 1804580015 '' 'cd ~/git-lab'
S 2274 1804580178 '' 'git clone -q --no-local --depth 1 page runner'
S 2275 1804580341 '' 'cd runner'
S 2276 1804580504 '' 'git log --oneline --no-decorate'
S 2277 1804580667 '' 'git describe'
S 2278 1804580830 '' 'cd ~/git-lab'
F 2279 build.sh <<'FIN'
#!/bin/sh
# Builds a web page with the tours, in the site folder.
version=${1:-draft}
mkdir -p site
{
  echo '<!DOCTYPE html>'
  echo '<html lang="en"><meta charset="utf-8">'
  echo '<title>City Tours</title>'
  echo '<h1>City Tours</h1>'
  echo '<ul>'
  for file in tours/*.txt; do
    title=$(sed -n 's/^title: //p' "$file")
    price=$(sed -n 's/^price: //p' "$file")
    hours=$(sed -n 's/^hours: //p' "$file")
    echo "<li>$title. Price: $price. Hours: $hours.</li>"
  done
  echo '</ul>'
  open=$(sed -n 's/^  Open: //p' booking.txt)
  echo "<p>Office: $open</p>"
  echo "<p>Version: $version</p>"
} > site/index.html
echo "Built site/index.html, version $version."
FIN
S 2280 1804581156 '' 'cd runner'
S 2281 1804581319 '' 'sh ../build.sh'
S 2282 1804581482 '' 'sh ../build.sh v1.1.0'
S 2283 1804581645 '' 'cat site/index.html'
S 2284 1804581808 '' 'git status --short'
S 2285 1804581971 '' 'cd ~/git-lab'
S 2286 1804582134 '' 'rm -rf page runner'
F 2287 publish.yml <<'FIN'
name: Publish the site

on:
  push:
    tags: ["v*"]

permissions:
  contents: read

jobs:
  build:
    runs-on: ubuntu-latest
    timeout-minutes: 5
    steps:
      - uses: actions/checkout@v7
      - name: Check every tour
        run: sh check.sh
      - name: Build the page
        run: sh build.sh "$GITHUB_REF_NAME"
      - uses: actions/upload-pages-artifact@v5
        with:
          path: site

  publish:
    needs: build
    runs-on: ubuntu-latest
    timeout-minutes: 15
    permissions:
      pages: write
      id-token: write
    environment:
      name: github-pages
      url: ${{ steps.deploy.outputs.page_url }}
    steps:
      - id: deploy
        uses: actions/deploy-pages@v5
FIN
S 2288 1804582460 '' 'cd ~/git-lab/city-tours'
S 2289 1804582623 '' 'git switch -q main'
S 2290 1804582786 '' 'git pull -q'
S 2291 1804582949 '' 'git status -sb'
S 2292 1804583112 '' 'git switch -q -c site'
S 2293 1804583275 '' 'cp ../build.sh .'
S 2294 1804583438 '' 'cp ../publish.yml .github/workflows/'
S 2295 1804583601 '' 'echo "site/" >> .gitignore'
S 2296 1804583764 '' 'sh build.sh'
S 2297 1804583927 '' 'git status --short'
S 2298 1804584090 '' 'cd .github/workflows'
S 2299 1804584253 '' 'printf '"'"'      - name: Build the page\n'"'"' >> check.yml'
S 2300 1804584416 '' 'printf '"'"'        run: sh build.sh\n'"'"' >> check.yml'
S 2301 1804584579 '' 'tail -n 4 check.yml'
S 2302 1804584742 '' 'cd ../..'
S 2303 1804584905 '' 'git add .gitignore build.sh .github/workflows/check.yml'
S 2304 1804585068 '' 'git commit -q -m "Build a page with the tours"'
S 2305 1804585231 '' 'git add .github'
S 2306 1804585394 '' 'git commit -q -m "Publish every version"'
S 2307 1804585557 '' 'git push -q -u origin site'
H 2308 1804585720 '' 'gh-pr 7 site'
H 2309 1804585883 '' 'gh-merge 7 site "Publish every version"'
S 2310 1804586046 '' 'git switch -q main'
S 2311 1804586209 '' 'git pull -q --prune'
S 2312 1804586372 '' 'git branch -d site'
S 2313 1804586535 '' 'sh check.sh'
S 2314 1804586698 '' 'git log --oneline --no-merges v1.0.0..main'
S 2315 1804586861 '' 'git tag -a v1.1.0 -m "Lighthouse tour and a web page"'
S 2316 1804587024 '' 'git log --oneline --no-decorate -1 v1.1.0'
S 2317 1804587187 '' 'git push -q origin v1.1.0'
S 2318 1804587350 '' 'git switch -q -c office-hours'
S 2319 1804587513 '' 'sed '"'"'s/9 to 18/9:00 to 18:00/'"'"' booking.txt > new.txt'
S 2320 1804587676 '' 'mv new.txt booking.txt'
S 2321 1804587839 '' 'git diff --stat'
S 2322 1804588002 '' 'grep Open booking.txt'
S 2323 1804588165 '' 'git commit -q -a -m "Write the office hours in full"'
S 2324 1804588328 '' 'git push -q -u origin office-hours'
H 2325 1804588491 '' 'gh-pr 8 office-hours'
H 2326 1804588654 '' 'gh-merge 8 office-hours "Write the office hours in full"'
S 2327 1804588817 '' 'git switch -q main'
S 2328 1804588980 '' 'git pull -q --prune'
S 2329 1804589143 '' 'git branch -d office-hours'
S 2330 1804589306 '' 'sh check.sh'
S 2331 1804589469 '' 'git tag -a v1.1.1 -m "Office hours in full"'
S 2332 1804589632 '' 'git log --oneline -1 --no-decorate v1.1.1'
S 2333 1804589795 '' 'git push -q origin v1.1.1'
S 2334 1804589958 '' 'git switch -q --detach v1.1.0'
S 2335 1804590121 '' 'git commit -q --allow-empty -m "Publish v1.1.0 again"'
S 2336 1804590284 '' 'git tag -a v1.1.2 -m "Back to v1.1.0"'
S 2337 1804590447 '' 'git diff v1.1.0 v1.1.2'
S 2338 1804590610 '' 'git push -q origin v1.1.2'
S 2339 1804590773 '' 'git switch -q --detach v1.1.1'
S 2340 1804590936 '' 'git commit -q --allow-empty -m "Publish v1.1.1 again"'
S 2341 1804591099 '' 'git tag -a v1.1.3 -m "Back to v1.1.1"'
S 2342 1804591262 '' 'git push -q origin v1.1.3'
S 2343 1804591425 '' 'git switch -q main'
S 2344 1804591588 '' 'git status -sb'
S 2345 1804591751 '' 'git log --oneline --graph --no-decorate -5'
S 2346 1804591914 '' 'git tag -n'
S 2347 1804592077 '' 'git ls-files .github build.sh'
S 2348 1804592240 '' 'cd ~/git-lab'
S 2349 1804592403 '' 'mkdir ex4'
S 2350 1804592566 '' 'cd ex4'
F 2351 send-prices.sh <<'FIN'
#!/bin/sh
# Pretends to send the prices to the agency's website.
echo "Sending with a key of ${#PRICES_TOKEN} characters."
echo "Prices sent."
FIN
S 2352 1804592892 '' 'sh send-prices.sh'
S 2353 1804593055 '' 'cd ~/git-lab'
S 2354 1804593218 '' 'git clone -q city-tours ex5'
S 2355 1804593381 '' 'cd ex5'
S 2356 1804593544 '' 'echo "title: Family Zoo <kids free>" > tours/zoo.txt'
S 2357 1804593707 '' 'echo "price: 16" >> tours/zoo.txt'
S 2358 1804593870 '' 'echo "hours: 2" >> tours/zoo.txt'
S 2359 1804594033 '' 'sh check.sh'
S 2360 1804594196 '' 'sh build.sh'
S 2361 1804594359 '' 'cd ~/git-lab'
S 2362 1804594522 '' 'git clone -q --bare city-tours shop.git'
S 2363 1804594685 '' 'git clone -q shop.git ex6'
S 2364 1804594848 '' 'cd ex6'
S 2365 1804595011 '' 'sed '"'"'s/price: 22/price: 2/'"'"' tours/castle.txt > new.txt'
S 2366 1804595174 '' 'mv new.txt tours/castle.txt'
S 2367 1804595337 '' 'echo "title: River Cruise" > tours/river.txt'
S 2368 1804595500 '' 'echo "price: 25" >> tours/river.txt'
S 2369 1804595663 '' 'echo "hours: 1" >> tours/river.txt'
S 2370 1804595826 '' 'git add .'
S 2371 1804595989 '' 'git commit -q -m "Add the river cruise"'
S 2372 1804596152 '' 'git tag -a v1.2.0 -m "River cruise"'
S 2373 1804596315 '' 'git push -q origin main v1.2.0'
S 2374 1804596478 '' 'cd ~/git-lab/ex4'
F 2375 send-prices.sh <<'FIN'
#!/bin/sh
# Pretends to send the prices to the agency's website.
if [ -z "$PRICES_TOKEN" ]; then
  echo "PRICES_TOKEN is empty. Nothing was sent."
  exit 1
fi
echo "Sending with a key of ${#PRICES_TOKEN} characters."
echo "Prices sent."
FIN
S 2376 1804596804 '' 'sh send-prices.sh'
S 2377 1804596967 '' 'PRICES_TOKEN=FAKE-KEY-0000 sh send-prices.sh'
S 2378 1804597130 '' 'cd ~/git-lab'
S 2379 1804597293 '' 'rm -rf ex4'
S 2380 1804597456 '' 'cd ~/git-lab/ex5'
S 2381 1804597619 '' 'grep Zoo site/index.html'
F 2382 build.sh <<'FIN'
#!/bin/sh
# Builds a web page with the tours, in the site folder.
version=${1:-draft}
text() {
  sed -n "s/^ *$1: //p" "$2" | sed 's/&/\&amp;/g; s/</\&lt;/g'
}
mkdir -p site
{
  echo '<!DOCTYPE html>'
  echo '<html lang="en"><meta charset="utf-8">'
  echo '<title>City Tours</title>'
  echo '<h1>City Tours</h1>'
  echo '<ul>'
  for file in tours/*.txt; do
    title=$(text title "$file")
    price=$(text price "$file")
    hours=$(text hours "$file")
    echo "<li>$title. Price: $price. Hours: $hours.</li>"
  done
  echo '</ul>'
  echo "<p>Office: $(text Open booking.txt)</p>"
  echo "<p>Version: $version</p>"
} > site/index.html
echo "Built site/index.html, version $version."
FIN
S 2383 1804597945 '' 'sh build.sh'
S 2384 1804598108 '' 'grep Zoo site/index.html'
S 2385 1804598271 '' 'cp build.sh ..'
S 2386 1804598434 '' 'cd ~/git-lab'
S 2387 1804598597 '' 'rm -rf ex5'
S 2388 1804598760 '' 'cd ~/git-lab/ex6'
S 2389 1804598923 '' 'git switch -q --detach v1.1.3'
S 2390 1804599086 '' 'git commit -q --allow-empty -m "Publish v1.1.3 again"'
S 2391 1804599249 '' 'git tag -a v1.2.1 -m "Back to v1.1.3"'
S 2392 1804599412 '' 'git diff v1.1.3 v1.2.1'
S 2393 1804599575 '' 'git push -q origin v1.2.1'
S 2394 1804599738 '' 'git switch -q main'
S 2395 1804599901 '' 'cd ~/git-lab/ex6'
S 2396 1804600064 '' 'git diff --stat v1.1.3 v1.2.0'
S 2397 1804600227 '' 'git diff v1.1.3 v1.2.0 -- tours/castle.txt'
S 2398 1804600390 '' 'git restore --source=v1.1.3 tours/castle.txt'
S 2399 1804600553 '' 'sh check.sh'
S 2400 1804600716 '' 'git commit -q -a -m "Put the castle price back"'
S 2401 1804600879 '' 'git diff v1.1.3 -- tours/castle.txt'
S 2402 1804601042 '' 'git tag -a v1.2.2 -m "Castle price corrected"'
S 2403 1804601205 '' 'git push -q origin main'
S 2404 1804601368 '' 'git push -q origin v1.2.2'
S 2405 1804601531 '' 'git describe'
S 2406 1804601694 '' 'cd ~/git-lab'
S 2407 1804601857 '' 'rm -rf ex6 shop.git'
S 2408 1805184163 '' 'cd ~/git-lab'
S 2409 1805184326 '' 'ls helpers.sh pre-commit'
S 2410 1805184489 '' 'git -C city-tours status -sb'
S 2411 1805184652 '' 'git -C city-tours tag -n -l v1.1.1'
H 2412 1805184815 '' 'cd ~/git-lab'
F 2413 final.sh <<'FIN'
#!/bin/sh
# Builds the practice office, in a new folder called final.
set -e
. ./helpers.sh
git clone -q -b main city-tours final/maya
cd final/maya
mail=$(git -C ../../city-tours config user.email)
git config user.email "$mail"
git reset -q --keep v1.1.1
git clone -q --bare . ../office.git
git remote set-url origin ../office.git
git fetch -q --prune

# Maya, before her vacation.
tour river "River Cruise" 25 1
save "Add the river cruise"
git tag -a v1.2.0 -m "River cruise"
git switch -q -c rooftop
tour rooftop "Rooftop Supper" 40 2
save "Add the rooftop supper"
echo "  Rooftop Supper: adults only." >> booking.txt
save "Say who can book the supper"
git switch -q main
git branch -q -D rooftop
tour bakery "Old Bakery" 14 2
save "Add the old bakery"
sed 's/^hours: 3/hours: 30/' tours/castle.txt > new.txt
mv new.txt tours/castle.txt
save "Review the castle tour"
git tag -a v1.3.0 -m "Old bakery"
git push -q origin main v1.2.0 v1.3.0
echo "title: Blossom Walk" > tours/blossom.txt

# Leo, while she is away.
git clone -q ../office.git ../leo
cd ../leo
git config user.name "Leo Rivas"
git config user.email "leo@example.com"
sed 's/more than 10/more than 8/' booking.txt > new.txt
mv new.txt booking.txt
save "Correct the group size"
git push -q origin main
git switch -q -c winter
tour winter "Winter Walk" 16 120
save "Add the winter walk"
echo "token=FAKE-TOKEN-DO-NOT-USE-0000" > web-key.txt
save "Keep the web key at hand"
echo "  Winter Walk: December to March." >> booking.txt
save "Say when the winter walk runs"
git push -q -u origin winter
echo "The office is ready."
FIN
S 2414 1805185141 '' 'cd ~/git-lab'
S 2415 1805185304 '' 'sh final.sh'
S 2416 1805185467 '' 'ls final'
S 2417 1805185630 '' 'cd ~/git-lab/final'
S 2418 1805185793 '' 'git clone -q --mirror office.git backup.git'
S 2419 1805185956 '' 'cd maya'
S 2420 1805186119 '' 'cd ~/git-lab/final/maya'
S 2421 1805186282 '' 'git status -sb'
S 2422 1805186445 '' 'git fetch -q'
S 2423 1805186608 '' 'git status -sb'
S 2424 1805186771 '' 'git branch -a'
S 2425 1805186934 '' 'git log --oneline --no-decorate v1.3.0..origin/main'
S 2426 1805187097 '' 'git log --oneline --no-decorate origin/main..origin/winter'
S 2427 1805187260 '' 'git --git-dir=../office.git tag -n'
S 2428 1805187423 '' 'git stash list'
S 2429 1805187586 '' 'cd ~/git-lab/final/leo'
S 2430 1805187749 '' 'git status -sb'
S 2431 1805187912 '' 'git log --all --oneline --no-decorate -S FAKE-TOKEN'
S 2432 1805188075 '' 'git branch -a --contains 0b7f2b2'
S 2433 1805188238 '' 'git tag --contains 0b7f2b2'
S 2434 1805188401 '' 'git show --stat --format=%s 0b7f2b2'
H 2435 1805188564 '' 'export VIEJO="$GIT_EDITOR"; export GIT_SEQUENCE_EDITOR=ed-lista GIT_EDITOR=ed-mensaje'
H 2436 1805188727 '' 'ed-lista -p "pick Add the winter walk" "drop Keep the web key at hand" "pick Say when the winter walk runs"'
S 2437 1805188890 '' 'git branch before-clean'
S 2438 1805189053 '' 'git rebase -i main'
S 2439 1805189216 '' 'git log --oneline --no-decorate main..winter'
S 2440 1805189379 '' 'git diff --stat before-clean'
S 2441 1805189542 '' 'git push -q --force-with-lease --force-if-includes \
origin winter'
S 2442 1805189705 '' 'git branch -D before-clean'
S 2443 1805189868 '' 'git log --all --oneline -S FAKE-TOKEN'
S 2444 1805190031 '' 'cd ~/git-lab/final'
S 2445 1805190194 '' 'rm -rf backup.git'
S 2446 1805190357 '' 'git clone -q --mirror office.git backup.git'
S 2447 1805190520 '' 'git --git-dir=office.git log --all --oneline -S FAKE-TOKEN'
S 2448 1805190683 '' 'cd maya'
S 2449 1805190846 '' 'git fetch -q'
S 2450 1805191009 '' 'git log --all --oneline -S FAKE-TOKEN'
S 2451 1805191172 '' 'cd ~/git-lab/final/leo'
S 2452 1805191335 '' 'cp ../../pre-commit .git/hooks/'
S 2453 1805191498 '' 'chmod +x .git/hooks/pre-commit'
S 2454 1805191661 '' 'echo "token=FAKE-TOKEN-DO-NOT-USE-0000" > web-key.txt'
S 2455 1805191824 '' 'git add web-key.txt'
S 2456 1805191987 '' 'git commit -m "Try the hook"'
S 2457 1805192150 '' 'git restore --staged web-key.txt'
S 2458 1805192313 '' 'rm web-key.txt'
S 2459 1805192476 '' 'git status -sb'
S 2460 1805192639 '' 'cd ~/git-lab/final/maya'
S 2461 1805192802 '' 'git show v1.2.0:tours/castle.txt'
S 2462 1805192965 '' 'git switch -q --detach v1.2.0'
S 2463 1805193128 '' 'git commit -q --allow-empty -m "Publish v1.2.0 again"'
S 2464 1805193291 '' 'git tag -a v1.3.1 -m "Back to v1.2.0"'
S 2465 1805193454 '' 'git diff v1.2.0 v1.3.1'
S 2466 1805193617 '' 'git push -q origin v1.3.1'
S 2467 1805193780 '' 'git switch -q main'
S 2468 1805193943 '' 'git --git-dir=../office.git tag -n'
S 2469 1805194106 '' 'cd ~/git-lab/final/maya'
S 2470 1805194269 '' 'git pull -q'
S 2471 1805194432 '' 'git log --oneline --no-decorate -S "hours: 30"'
S 2472 1805194595 '' 'git show --format=%s effee2a'
S 2473 1805194758 '' 'git log --oneline --no-decorate v1.3.0..main'
S 2474 1805194921 '' 'sh check.sh'
S 2475 1805195084 '' 'git switch -q -c blossom'
S 2476 1805195247 '' 'git add tours/blossom.txt'
S 2477 1805195410 '' 'git commit -q -m "Start the blossom walk"'
S 2478 1805195573 '' 'git switch -q main'
S 2479 1805195736 '' 'sh check.sh'
S 2480 1805195899 '' 'git switch -q -c fix-castle'
H 2481 1805196062 '' 'awk '"'"'{print} /^  done\r?$/{print "  hours=$(sed -n '"'"'"'"'"'"'"'"'s/^hours: \\([0-9]*\\).*/\\1/p'"'"'"'"'"'"'"'"' \"$file\")"; print "  if [ \"${hours:-0}\" -gt 12 ]; then"; print "    echo \"$file: $hours hours is too long\""; print "    status=1"; print "  fi"}'"'"' check.sh > new.txt; mv new.txt check.sh'
S 2482 1805196225 '' 'git diff --stat'
S 2483 1805196388 '' 'sh check.sh'
S 2484 1805196551 '' 'git revert --no-edit effee2a'
S 2485 1805196714 '' 'sh check.sh'
S 2486 1805196877 '' 'git commit -q -a -m "Reject tours longer than 12 hours"'
S 2487 1805197040 '' 'git switch -q main'
S 2488 1805197203 '' 'git merge -q --no-ff --no-edit fix-castle'
S 2489 1805197366 '' 'git tag -a v1.3.2 -m "Castle hours corrected"'
S 2490 1805197529 '' 'git diff --stat v1.3.0 v1.3.2'
S 2491 1805197692 '' 'git push -q origin main'
S 2492 1805197855 '' 'git push -q origin v1.3.2'
S 2493 1805198018 '' 'git branch -d fix-castle'
S 2494 1805198181 '' 'cd ~/git-lab/final/maya'
S 2495 1805198344 '' 'git reflog | grep supper'
S 2496 1805198507 '' 'git branch rooftop 8c8add6'
S 2497 1805198670 '' 'git log --oneline --no-decorate main..rooftop'
S 2498 1805198833 '' 'git switch -q rooftop'
S 2499 1805198996 '' 'git rebase -q main'
S 2500 1805199159 '' 'sh check.sh'
S 2501 1805199322 '' 'git diff --stat main'
S 2502 1805199485 '' 'git push -q -u origin rooftop'
S 2503 1805199648 '' 'git switch -q main'
S 2504 1805199811 '' 'cd ~/git-lab/final/maya'
S 2505 1805199974 '' 'git merge -q --no-ff --no-edit rooftop'
S 2506 1805200137 '' 'sh check.sh'
S 2507 1805200300 '' 'git fetch -q'
S 2508 1805200463 '' 'git switch -q winter'
S 2509 1805200626 '' 'git merge main'
S 2510 1805200789 '' 'tail -n 6 booking.txt'
H 2511 1805200952 '' 'grep -v -E '"'"'^(<<<<<<<|=======|>>>>>>>|[|]{7})'"'"' booking.txt > new.txt; mv new.txt booking.txt'
S 2512 1805201115 '' 'tail -n 3 booking.txt'
S 2513 1805201278 '' 'git add booking.txt'
S 2514 1805201441 '' 'git commit -q --no-edit'
S 2515 1805201604 '' 'sh check.sh'
S 2516 1805201767 '' 'sed '"'"'s/^hours: 120/hours: 2/'"'"' tours/winter.txt > new.txt'
S 2517 1805201930 '' 'mv new.txt tours/winter.txt'
S 2518 1805202093 '' 'sh check.sh'
S 2519 1805202256 '' 'git commit -q -a -m "Write the winter length in hours"'
S 2520 1805202419 '' 'git push -q origin winter'
S 2521 1805202582 '' 'git switch -q main'
S 2522 1805202745 '' 'git merge -q --no-ff --no-edit winter'
S 2523 1805202908 '' 'sh check.sh'
S 2524 1805203071 '' 'git log --oneline --no-decorate --no-merges v1.3.2..main'
S 2525 1805203234 '' 'git branch --no-merged'
S 2526 1805203397 '' 'sh build.sh v1.4.0'
S 2527 1805203560 '' 'grep Hours site/index.html'
S 2528 1805203723 '' 'git tag -a v1.4.0 -m "Rooftop supper and winter walk"'
S 2529 1805203886 '' 'git push -q origin main'
S 2530 1805204049 '' 'git push -q origin v1.4.0'
S 2531 1805204212 '' 'cd ~/git-lab/final/leo'
S 2532 1805204375 '' 'git switch -q main'
S 2533 1805204538 '' 'git pull -q'
S 2534 1805204701 '' 'git describe'
S 2535 1805204864 '' 'git status -sb'
S 2536 1805205027 '' 'cd ~/git-lab/final/maya'
S 2537 1805205190 '' 'git log main blossom --format='"'"'%ae%n%ce'"'"' | sort -u'
H 2538 1805205353 '' 'gh-new city-tours-final'
S 2539 1805205516 '' 'git remote add github \
git@github.com:maya-example/city-tours-final.git'
S 2540 1805205679 '' 'git push -q github main'
S 2541 1805205842 '' 'git switch -q blossom'
S 2542 1805206005 '' 'git rebase -q main'
S 2543 1805206168 '' 'echo "price: 15" >> tours/blossom.txt'
S 2544 1805206331 '' 'echo "hours: 2" >> tours/blossom.txt'
S 2545 1805206494 '' 'sh check.sh'
S 2546 1805206657 '' 'git commit -q -a -m "Finish the blossom walk"'
S 2547 1805206820 '' 'git push -q -u github blossom'
H 2548 1805206983 '' 'export GHREPO=city-tours-final; gh-pr 1 blossom; gh-merge 1 blossom "Add the blossom walk"; unset GHREPO'
S 2549 1805207146 '' 'git switch -q main'
S 2550 1805207309 '' 'git pull -q github main'
S 2551 1805207472 '' 'sh check.sh'
S 2552 1805207635 '' 'git push -q origin main'
S 2553 1805207798 '' 'git tag -a v1.5.0 -m "Blossom walk"'
S 2554 1805207961 '' 'git push -q origin v1.5.0'
S 2555 1805208124 '' 'git push -q github v1.5.0'
S 2556 1805208287 '' 'cd ~/git-lab'
S 2557 1805208450 '' 'rm -rf final'
S 2558 1805208613 '' 'rm final.sh'
S 2559 1805208776 '' 'git -C city-tours status -sb'
S 2560 1805208939 '' ls
H 2561 1805209102 '' 'export GIT_EDITOR="$VIEJO"; unset GIT_SEQUENCE_EDITOR'
S 2562 1805209265 '' 'cd ~/git-lab/city-tours'
S 2563 1805209428 '' 'git rev-parse --show-object-format'
S 2564 1805209591 '' 'git rev-parse --show-ref-format'
S 2565 1805209754 '' 'cd ~/git-lab'
S 2566 1805209917 '' 'git init -q --object-format=sha256 tours-256'
S 2567 1805210080 '' 'git -C tours-256 rev-parse --show-object-format'
S 2568 1805210243 '' 'git -C city-tours fast-export --signed-tags=strip \
--branches --tags > history.txt'
S 2569 1805210406 '' 'git -C tours-256 fast-import --quiet < history.txt'
S 2570 1805210569 '' 'git -C tours-256 reset -q --hard'
S 2571 1805210732 '' 'git -C tours-256 log --oneline --no-decorate -3'
S 2572 1805210895 '' 'git -C tours-256 fast-export --branches --tags | \
diff history.txt -'
S 2573 1805211058 '' 'git -C city-tours log -1 --format="%H"'
S 2574 1805211221 '' 'git -C tours-256 log -1 --format="%H"'
S 2575 1805211384 '' 'git init -q --bare --object-format=sha256 server.git'
S 2576 1805211547 '' 'cd tours-256'
S 2577 1805211710 '' 'git remote add origin ../server.git'
S 2578 1805211873 '' 'git push -q -u origin main'
S 2579 1805212036 '' 'git push -q origin --tags'
S 2580 1805212199 '' 'git status -sb'
S 2581 1805212362 '' 'cd ~/git-lab'
S 2582 1805212525 '' 'rm -rf tours-256 server.git'
S 2583 1805212688 '' 'rm history.txt'
S 2584 1805212851 '' 'git -C city-tours status -sb'
