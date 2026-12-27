S 0 1801469160 '' 'git --version'
S 1 1801469340 '' 'mkdir ~/git-lab'
S 2 1801469520 '' 'cd ~/git-lab'
S 3 1801469700 '' pwd
S 4 1801469880 '' 'git config --global user.name "Maya Torres"'
S 5 1801470060 '' 'git config --global user.email "maya@example.com"'
S 6 1801470240 '' 'git config --global init.defaultBranch main'
S 7 1801470420 '' 'git config --global init.defaultObjectFormat sha1'
S 8 1801470600 '' 'git config --global init.defaultRefStorageFormat files'
S 9 1801470780 '' 'git config --global --list'
S 10 1801470960 '' 'git init first-steps'
S 11 1801471140 '' 'cd first-steps'
S 12 1801471320 '' 'ls -a'
F 13 menu.txt <<'FIN'
Coffee  1.50
Tea     1.40
Toast   2.20
FIN
S 14 1801471680 '' 'git status --short'
S 15 1801471860 '' 'git add menu.txt'
S 16 1801472040 '' 'git commit -m "Add the menu"'
S 17 1801472220 '' 'git status'
S 18 1801472400 '' 'cd ~/git-lab/first-steps'
S 19 1801472580 '' 'rm menu.txt'
S 20 1801472760 '' ls
S 21 1801472940 '' 'git status --short'
S 22 1801473120 '' 'git restore menu.txt'
S 23 1801473300 '' 'cat menu.txt'
S 24 1801473480 '' 'git status --short'
F 25 faq.txt <<'FIN'
Dogs: welcome on the terrace
Wifi: ask at the bar
FIN
S 26 1801473840 '' 'git add faq.txt'
S 27 1801474020 '' 'git commit -m "Add common questions"'
F 28 menu.txt <<'FIN'
Coffee  1.70
Tea     1.40
Toast   2.20
FIN
S 29 1801474380 '' 'git add menu.txt'
S 30 1801474560 '' 'git commit -m "Raise the coffee price"'
S 31 1801474740 '' 'git log --oneline'
S 32 1801475100 '' 'git show --stat 6de28ec'
S 33 1801475460 '' 'git ls-tree --name-only 6de28ec'
S 34 1801475820 '' 'git ls-tree --name-only 28bf6f9'
S 35 1801476180 '' 'git show 28bf6f9:menu.txt'
S 36 1801476360 '' 'cat menu.txt'
S 37 1801476720 '' 'git restore --source=28bf6f9 menu.txt'
S 38 1801476900 '' 'cat menu.txt'
S 39 1801477080 '' 'git status --short'
S 40 1801477260 '' 'git restore menu.txt'
S 41 1801477440 '' 'cat menu.txt'
S 42 1801477620 '' 'cd ~/git-lab/first-steps'
S 43 1801477800 '' 'rm faq.txt'
S 44 1801477980 '' 'git add faq.txt'
S 45 1801478160 '' 'git commit -m "Remove common questions"'
S 46 1801478340 '' 'git restore faq.txt'
S 47 1801478520 '' 'git log --oneline'
S 48 1801478880 '' 'git restore --source=6de28ec faq.txt'
S 49 1801479060 '' ls
S 50 1801479240 '' 'git add faq.txt'
S 51 1801479420 '' 'git commit -m "Bring back common questions"'
S 52 1801479600 '' 'cd ~/git-lab/first-steps'
S 53 1801479780 '' 'echo "Sell cakes on Sundays" > new.txt'
S 54 1801479960 '' 'rm new.txt'
S 55 1801480140 '' 'git restore new.txt'
S 56 1801480320 '' 'cd ~/git-lab'
S 57 1801480500 '' 'rm -rf first-steps'
S 58 1801480680 '' ls
S 59 1801480860 '' 'cd ~/git-lab'
S 60 1801481040 '' 'git init city-tours'
S 61 1801481220 '' 'cd city-tours'
S 62 1801481400 '' 'mkdir tours'
F 63 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 15
hours: 2
FIN
S 64 1801481760 '' 'git status --short'
S 65 1801481940 '' 'git add tours'
S 66 1801482120 '' 'git commit -m "Add the old town tour"'
F 67 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 3
FIN
S 68 1801482480 '' 'git add tours'
S 69 1801482660 '' 'git commit -m "Add the harbor tour"'
F 70 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 18
hours: 2
FIN
S 71 1801483020 '' 'git add tours'
S 72 1801483200 '' 'git commit -m "Raise the old town price"'
S 73 1801483380 '' 'git log --oneline'
S 74 1801483560 '' 'cd ~/git-lab/city-tours'
S 75 1801483740 '' 'rm -r tours'
S 76 1801483920 '' ls
S 77 1801484100 '' 'git status --short'
S 78 1801484280 '' 'git restore tours'
S 79 1801484460 '' 'ls tours'
S 80 1801484640 '' 'git status --short'
S 81 1801484820 '' 'cd ~/git-lab/city-tours'
S 82 1801485000 '' 'rm tours/harbor.txt'
S 83 1801485180 '' 'git add tours'
S 84 1801485360 '' 'git commit -m "Remove the harbor tour"'
S 85 1801485540 '' 'ls tours'
S 86 1801485720 '' 'git log --oneline -- tours/harbor.txt'
S 87 1801486080 '' 'git show 88cab83:tours/harbor.txt'
S 88 1801486440 '' 'git restore --source=88cab83 tours/harbor.txt'
S 89 1801486620 '' 'git add tours'
S 90 1801486800 '' 'git commit -m "Bring back the harbor tour"'
S 91 1801486980 '' 'git status'
S 92 1801487160 '' 'git log --oneline'
S 93 1801487340 '' 'ls tours'
S 94 1801487520 '' 'cat tours/old-town.txt'
S 95 1801487700 '' 'mkdir -p ~/git-lab/ex6/photos'
S 96 1801487880 '' 'cd ~/git-lab/ex6'
S 97 1801488060 '' 'echo "Private" > diary.txt'
S 98 1801488240 '' 'git init -q .'
S 99 1801488420 '' 'cd photos'
S 100 1801488600 '' 'echo "Beach, July" > album.txt'
S 101 1801488780 '' 'git status --short'
S 102 1801488960 '' 'mkdir ~/git-lab/ex3'
S 103 1801489140 '' 'cd ~/git-lab/ex3'
S 104 1801489320 '' 'git init -q .'
S 105 1801489500 '' 'echo "Meeting on Monday" > notes.txt'
S 106 1801489680 '' 'git add notes.txt'
S 107 1801489860 '' 'git commit -q -m "Add the meeting day"'
S 108 1801490040 '' 'echo "Meeting on Thursday" > notes.txt'
S 109 1801490220 '' 'git add notes.txt'
S 110 1801490400 '' 'git commit -q -m "Move the meeting"'
S 111 1801490580 '' 'git log --oneline'
S 112 1801490940 '' 'git show 41e8629:notes.txt'
S 113 1801491120 '' 'cat notes.txt'
S 114 1801491300 '' 'cd ~/git-lab'
S 115 1801491480 '' 'rm -rf ex3'
S 116 1801491660 '' 'mkdir ~/git-lab/ex4'
S 117 1801491840 '' 'cd ~/git-lab/ex4'
S 118 1801492020 '' 'git init -q .'
S 119 1801492200 '' 'echo "Buy bread" > shopping.txt'
S 120 1801492380 '' 'echo "Call the bank" > calls.txt'
S 121 1801492560 '' 'git add .'
S 122 1801492740 '' 'git commit -q -m "Add two lists"'
S 123 1801492920 '' 'rm shopping.txt calls.txt'
S 124 1801493100 '' 'git status --short'
S 125 1801493280 '' 'git restore shopping.txt'
S 126 1801493460 '' 'git status --short'
S 127 1801493640 '' 'git add calls.txt'
S 128 1801493820 '' 'git commit -m "Remove the calls list"'
S 129 1801494000 '' ls
S 130 1801494180 '' 'git status --short'
S 131 1801494360 '' 'cd ~/git-lab'
S 132 1801494540 '' 'rm -rf ex4'
S 133 1801494720 '' 'mkdir ~/git-lab/ex5'
S 134 1801494900 '' 'cd ~/git-lab/ex5'
S 135 1801495080 '' 'git init -q .'
S 136 1801495260 '' 'git config user.email "maya@work.example"'
S 137 1801495440 '' 'git config user.email'
S 138 1801495620 '' 'git config --show-origin user.email'
S 139 1801495800 '' 'git config --show-origin user.name'
S 140 1801495980 '' 'echo "Report" > report.txt'
S 141 1801496160 '' 'git add report.txt'
S 142 1801496340 '' 'git commit -q -m "Add the report"'
S 143 1801496520 '' 'git log --format="%an <%ae>"'
S 144 1801496700 '' 'cd ~/git-lab'
S 145 1801496880 '' 'git config user.email'
S 146 1801497060 '' 'rm -rf ex5'
S 147 1801497240 '' 'cd ~/git-lab/ex6/photos'
S 148 1801497420 '' 'git rev-parse --show-toplevel'
S 149 1801497600 '' 'git log --oneline'
S 150 1801497780 '' 'ls -a ..'
S 151 1801497960 '' 'cd ~/git-lab/ex6/photos'
S 152 1801498140 '' pwd
S 153 1801498320 '' 'rm -rf ../.git'
S 154 1801498500 '' 'git init -q .'
S 155 1801498680 '' 'git rev-parse --show-toplevel'
S 156 1801498860 '' 'git status --short'
S 157 1801499040 '' 'git add album.txt'
S 158 1801499220 '' 'git commit -m "Add the album"'
S 159 1801499580 '' 'git ls-tree --name-only 4656c28'
S 160 1801499760 '' 'ls ..'
S 161 1801499940 '' 'cd ~/git-lab'
S 162 1801500120 '' 'rm -rf ex6'
S 163 1801500300 '' ls
S 164 1801500480 '' 'cd ~/git-lab'
S 165 1801500660 '' 'cp -r city-tours daily'
S 166 1801500840 '' 'cd daily'
S 167 1801501020 '' 'git log --oneline -1'
S 168 1801501200 '' 'git status'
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
S 171 1801501740 '' 'git add tours/old-town.txt'
S 172 1801501920 '' 'git status'
F 173 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 2
FIN
S 174 1801502280 '' 'git status --short'
S 175 1801502460 '' 'git diff'
S 176 1801502640 '' 'git diff --staged'
S 177 1801502820 '' 'git commit -m "Raise the old town price to 19"'
S 178 1801503000 '' 'git status --short'
S 179 1801503180 '' 'git add tours/harbor.txt'
F 180 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 21
hours: 2
FIN
S 181 1801503540 '' 'git status --short'
S 182 1801503720 '' 'git commit -m "Shorten the harbor tour"'
S 183 1801503900 '' 'git status --short'
S 184 1801504080 '' 'git show HEAD:tours/harbor.txt'
S 185 1801504260 '' 'git add tours/harbor.txt'
S 186 1801504440 '' 'git commit -m "Raise the harbor price to 21"'
S 187 1801504620 '' 'echo "Ask Leo about the bridge" > todo.txt'
S 188 1801504800 '' 'git add .'
S 189 1801504980 '' 'git status --short'
S 190 1801505160 '' 'git restore --staged todo.txt'
S 191 1801505340 '' 'git status --short'
S 192 1801505520 '' 'git commit -m "Add the river cruise"'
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
S 194 1801505880 '' 'git add welcome.txt'
S 195 1801506060 '' 'git commit -m "Add the welcome sheet"'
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
K 197 1801506420 'y n' 'git add -p welcome.txt'
S 198 1801506600 '' 'git status --short'
S 199 1801506780 '' 'git diff --staged --stat'
S 200 1801506960 '' 'git commit -m "Move the meeting point to the fountain"'
S 201 1801507140 '' 'git add welcome.txt'
S 202 1801507320 '' 'git commit -m "Say that tips are not expected"'
S 203 1801507500 '' 'git mv tours/river.txt tours/river-cruise.txt'
S 204 1801507680 '' 'git status --short'
S 205 1801507860 '' 'git commit -m "Rename the river cruise file"'
S 206 1801508040 '' 'echo "  Bring water in summer." >> welcome.txt'
S 207 1801508220 '' 'git add welcome.txt'
S 208 1801508400 '' 'git commit -m "Ask guests to bring water in summer" \
    -m "Two guests felt unwell on the July tours."'
S 209 1801508580 '' 'git log -1'
S 210 1801508760 '' 'mkdir drafts'
S 211 1801508940 '' 'echo "Castle, maybe in May" > drafts/castle.txt'
S 212 1801509120 '' 'git status --short'
F 213 .gitignore <<'FIN'
# Personal notes
todo.txt

# Unfinished tours
drafts/

# Files created by the operating system
.DS_Store
Thumbs.db
FIN
S 214 1801509480 '' 'git status --short'
S 215 1801509660 '' 'git add .gitignore'
S 216 1801509840 '' 'git commit -m "Ignore drafts and personal files"'
S 217 1801510020 '' 'git check-ignore -v todo.txt drafts/castle.txt'
S 218 1801510200 '' 'git log --oneline -3'
S 219 1801510380 '' 'git log --oneline --stat -2'
S 220 1801510560 '' 'git log --oneline -p -1 -- tours/harbor.txt'
S 221 1801510740 '' 'git log --oneline -3'
S 222 1801510920 '' 'git branch --show-current'
S 223 1801511100 '' 'git rev-parse HEAD main'
S 224 1801511280 '' 'echo "  Dogs are welcome on a leash." >> welcome.txt'
S 225 1801511460 '' 'git add welcome.txt'
S 226 1801511640 '' 'git commit -m "Allow dogs on a leash"'
S 227 1801511820 '' 'git log --oneline -3'
S 228 1801512000 '' 'git show --stat --oneline HEAD'
S 229 1801512180 '' 'git show --stat --oneline HEAD~1'
S 230 1801512360 '' 'cd ~/git-lab'
S 231 1801512540 '' 'rm -rf daily'
S 232 1801512720 '' ls
S 233 1801512900 '' 'cd ~/git-lab/city-tours'
S 234 1801513080 '' 'git status --short'
S 235 1801513260 '' 'git log --oneline -1'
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
S 238 1801513800 '' 'git add booking.txt'
S 239 1801513980 '' 'git commit -m "Add the booking information"'
S 240 1801514160 '' 'git add .gitignore'
S 241 1801514340 '' 'git commit -m "Ignore drafts and system files"'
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
S 244 1801514880 '' 'git status --short'
S 245 1801515060 '' 'git diff'
S 246 1801515240 '' 'git add tours/castle.txt'
S 247 1801515420 '' 'git diff --staged --stat'
S 248 1801515600 '' 'git commit -m "Add the castle tour"'
K 249 1801515780 'y n' 'git add -p booking.txt'
S 250 1801515960 '' 'git diff --staged'
S 251 1801516140 '' 'git commit -m "Fix the office phone number"'
S 252 1801516320 '' 'git diff --stat'
S 253 1801516500 '' 'git add booking.txt'
S 254 1801516680 '' 'git commit -m "Allow free cancellation up to 24 hours" \
    -m "Guides can now be reassigned the day before."'
S 255 1801516860 '' 'git status'
S 256 1801517040 '' 'git log --oneline --stat -3'
S 257 1801517220 '' 'git rev-list --count HEAD'
S 258 1801517400 '' 'mkdir ~/git-lab/ex3'
S 259 1801517580 '' 'cd ~/git-lab/ex3'
S 260 1801517760 '' 'git init -q .'
S 261 1801517940 '' 'echo "Summer party" > poster.txt'
S 262 1801518120 '' 'git add poster.txt'
S 263 1801518300 '' 'git commit -q -m "Add the poster"'
S 264 1801518480 '' 'echo "Summer party, July 12" > poster.txt'
S 265 1801518660 '' 'echo "Band: 400" > budget.txt'
S 266 1801518840 '' 'git add .'
S 267 1801519020 '' 'mkdir ~/git-lab/ex4'
S 268 1801519200 '' 'cd ~/git-lab/ex4'
S 269 1801519380 '' 'git init -q .'
S 270 1801519560 '' 'echo "Welcome" > index.txt'
S 271 1801519740 '' 'echo "theme: dark" > settings.local'
S 272 1801519920 '' 'git add .'
S 273 1801520100 '' 'git commit -q -m "Add the first page"'
S 274 1801520280 '' 'echo "settings.local" > .gitignore'
S 275 1801520460 '' 'git add .gitignore'
S 276 1801520640 '' 'git commit -q -m "Ignore local settings"'
S 277 1801520820 '' 'echo "theme: light" > settings.local'
S 278 1801521000 '' 'git status --short'
S 279 1801521180 '' 'mkdir ~/git-lab/ex5'
S 280 1801521360 '' 'cd ~/git-lab/ex5'
S 281 1801521540 '' 'git init -q .'
S 282 1801521720 '' 'echo "Closed on Mondays" > notice.txt'
S 283 1801521900 '' 'git add notice.txt'
S 284 1801522080 '' 'git commit -q -m "Add the notice"'
S 285 1801522260 '' 'echo "Closed on Tuesdays" > notice.txt'
S 286 1801522440 '' 'git add notice.txt'
S 287 1801522620 '' 'echo "Closed on Tuesdays and Sundays" > notice.txt'
S 288 1801522800 '' 'git commit -q -m "Update the closing days"'
S 289 1801522980 '' 'mkdir ~/git-lab/ex6'
S 290 1801523160 '' 'cd ~/git-lab/ex6'
S 291 1801523340 '' 'git init -q .'
S 292 1801523520 '' 'printf "Bread 2\nMilk 1\nEggs 3\nRice 2\n" > prices.txt'
S 293 1801523700 '' 'git add prices.txt'
S 294 1801523880 '' 'git commit -q -m "Add the price list"'
S 295 1801524060 '' 'printf "Bread 3\nMilk 1\nEggs 3\nRice 1\n" > prices.txt'
S 296 1801524240 '' 'cd ~/git-lab/ex3'
S 297 1801524420 '' 'git status --short'
S 298 1801524600 '' 'git restore --staged budget.txt'
S 299 1801524780 '' 'git status --short'
S 300 1801524960 '' 'git commit -m "Add the date to the poster"'
S 301 1801525140 '' 'git show --stat --oneline HEAD'
S 302 1801525320 '' 'cat budget.txt'
S 303 1801525500 '' 'cd ~/git-lab'
S 304 1801525680 '' 'rm -rf ex3'
S 305 1801525860 '' 'cd ~/git-lab/ex4'
S 306 1801526040 '' 'git ls-files'
S 307 1801526220 '' 'git rm --cached settings.local'
S 308 1801526400 '' 'git status --short'
S 309 1801526580 '' 'git commit -m "Stop tracking local settings"'
S 310 1801526760 '' 'echo "theme: blue" > settings.local'
S 311 1801526940 '' 'git status --short'
S 312 1801527120 '' 'git ls-files'
S 313 1801527300 '' 'cat settings.local'
S 314 1801527480 '' 'cd ~/git-lab'
S 315 1801527660 '' 'rm -rf ex4'
S 316 1801527840 '' 'cd ~/git-lab/ex5'
S 317 1801528020 '' 'git status --short'
S 318 1801528200 '' 'git show HEAD:notice.txt'
S 319 1801528380 '' 'git diff'
S 320 1801528560 '' 'git add notice.txt'
S 321 1801528740 '' 'git diff --staged --stat'
S 322 1801528920 '' 'git commit -m "Add Sundays to the closing days"'
S 323 1801529100 '' 'git status --short'
S 324 1801529280 '' 'cd ~/git-lab'
S 325 1801529460 '' 'rm -rf ex5'
S 326 1801529640 '' 'cd ~/git-lab/ex6'
K 327 1801529820 's y n' 'git add -p prices.txt'
S 328 1801530000 '' 'git diff --staged --stat'
S 329 1801530180 '' 'git commit -m "Raise the bread price"'
S 330 1801530360 '' 'git add prices.txt'
S 331 1801530540 '' 'git commit -m "Lower the rice price"'
S 332 1801530720 '' 'git show --oneline HEAD~1'
S 333 1801530900 '' 'cd ~/git-lab'
S 334 1801531080 '' 'rm -rf ex6'
S 335 1801531260 '' ls
S 336 1801641780 '' 'cd ~/git-lab'
S 337 1801641960 '' 'cp -r city-tours undo'
S 338 1801642140 '' 'cd undo'
S 339 1801642320 '' 'git status --short'
S 340 1801642500 '' 'git log --oneline -3'
F 341 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 2
hours: 3
FIN
S 342 1801642860 '' 'git status --short'
S 343 1801643040 '' 'git diff'
S 344 1801643220 '' 'git restore tours/castle.txt'
S 345 1801643400 '' 'git status --short'
S 346 1801643580 '' 'echo "Bring a hat" >> tours/castle.txt'
S 347 1801643760 '' 'git add tours/castle.txt'
S 348 1801643940 '' 'git restore tours/castle.txt'
S 349 1801644120 '' 'git status --short'
S 350 1801644300 '' 'git restore --staged --worktree tours/castle.txt'
S 351 1801644480 '' 'git status --short'
S 352 1801644660 '' 'mkdir ideas'
S 353 1801644840 '' 'echo "Ghost tour" > ideas/ghosts.txt'
S 354 1801645020 '' 'echo "Try the ferry" > notes.txt'
S 355 1801645200 '' 'git status --short'
S 356 1801645380 '' 'git restore .'
S 357 1801645560 '' 'git status --short'
S 358 1801645740 '' 'cd ~/git-lab/undo'
S 359 1801645920 '' 'git clean -n -d'
S 360 1801646100 '' 'git clean -f -d'
S 361 1801646280 '' 'git status --short'
F 362 tours/museum.txt <<'FIN'
title: City Museum
price: 12
hours: 2
FIN
S 363 1801646640 '' 'git add tours/museum.txt'
S 364 1801646820 '' 'git commit -m "Add the musem tour"'
S 365 1801647000 '' 'git log --oneline -2'
S 366 1801647180 '' 'git commit --amend -m "Add the museum tour"'
S 367 1801647360 '' 'git log --oneline -2'
S 368 1801647540 '' 'echo "Room 1: old maps" > rooms.txt'
S 369 1801647720 '' 'git add rooms.txt'
S 370 1801647900 '' 'git commit --amend --no-edit'
S 371 1801648080 '' 'git show --stat --oneline HEAD'
S 372 1801648260 '' 'echo "Room 2: ships" >> rooms.txt'
S 373 1801648440 '' 'git add rooms.txt'
S 374 1801648620 '' 'git commit -q -m "Add room 2"'
S 375 1801648800 '' 'echo "Room 3: clocks" >> rooms.txt'
S 376 1801648980 '' 'git add rooms.txt'
S 377 1801649160 '' 'git commit -q -m "Add room 3"'
S 378 1801649340 '' 'git log --oneline -4'
S 379 1801649520 '' 'git reset --soft HEAD~2'
S 380 1801649700 '' 'git log --oneline -2'
S 381 1801649880 '' 'git status --short'
S 382 1801650060 '' 'git diff --staged'
S 383 1801650240 '' 'git commit -m "Add rooms 2 and 3"'
S 384 1801650420 '' 'git log --oneline -2'
S 385 1801650600 '' 'git reset HEAD~1'
S 386 1801650780 '' 'git status --short'
S 387 1801650960 '' 'git add rooms.txt'
S 388 1801651140 '' 'git commit -m "Add the ship and clock rooms"'
S 389 1801651320 '' 'echo "Room 4: toys" >> rooms.txt'
S 390 1801651500 '' 'git status --short'
S 391 1801651680 '' 'git reset --hard HEAD~2'
S 392 1801651860 '' 'git status --short'
S 393 1801652040 '' 'git log --oneline -2'
S 394 1801652220 '' ls
S 395 1801652400 '' 'git reflog -4'
S 396 1801652760 '' 'git branch rescue cd23df4'
S 397 1801652940 '' 'git log --oneline -3 rescue'
S 398 1801653120 '' 'git reset --hard rescue'
S 399 1801653300 '' 'git branch -d rescue'
S 400 1801653480 '' 'cat rooms.txt'
S 401 1801653660 '' 'echo "Room 4: toys" >> rooms.txt'
S 402 1801653840 '' 'git reset --keep HEAD~2'
S 403 1801654020 '' 'git log --oneline -1'
S 404 1801654200 '' 'cat rooms.txt'
S 405 1801654380 '' 'git add rooms.txt'
S 406 1801654560 '' 'git commit -m "Add the toy room"'
S 407 1801654740 '' 'git branch safe'
S 408 1801654920 '' 'git reset --keep HEAD~1'
S 409 1801655100 '' 'git log --oneline -1'
S 410 1801655280 '' 'git reset --keep safe'
S 411 1801655460 '' 'git log --oneline -1'
S 412 1801655640 '' 'git branch -d safe'
S 413 1801655820 '' 'git log --oneline -- booking.txt'
S 414 1801656180 '' 'git revert --no-edit b88ee9a'
S 415 1801656360 '' 'git log --format="%h %s" -3'
S 416 1801656540 '' 'git show --format=%s HEAD'
F 417 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 418 1801656900 '' 'echo "Ask about boats" > boats.txt'
S 419 1801657080 '' 'git status --short'
S 420 1801657260 '' 'git stash push -u -m "Harbor price"'
S 421 1801657440 '' 'git status --short'
S 422 1801657620 '' 'git stash list'
S 423 1801657800 '' 'echo "  Closed on January 1." >> booking.txt'
S 424 1801657980 '' 'git add booking.txt'
S 425 1801658160 '' 'git commit -m "Close the office on January 1"'
S 426 1801658340 '' 'git stash pop --quiet'
S 427 1801658520 '' 'git status --short'
S 428 1801658700 '' 'git stash list'
S 429 1801658880 '' 'git add tours/harbor.txt boats.txt'
S 430 1801659060 '' 'git commit -q -m "Raise the harbor price to 22"'
S 431 1801659240 '' 'echo "Group of 20: 300" > groups.txt'
S 432 1801659420 '' 'git add groups.txt'
S 433 1801659600 '' 'git status --short'
S 434 1801659780 '' 'git reset --hard'
S 435 1801659960 '' ls
S 436 1801660140 '' 'git fsck --no-progress | grep blob'
S 437 1801660500 '' 'git show 702ccbf'
S 438 1801660860 '' 'git show 702ccbf > groups.txt'
S 439 1801661040 '' 'git status --short'
S 440 1801661220 '' 'cd ~/git-lab'
S 441 1801661400 '' 'rm -rf undo'
S 442 1801661580 '' ls
S 443 1801661760 '' 'cd ~/git-lab'
S 444 1801661940 '' 'cp -r city-tours accident'
S 445 1801662120 '' 'cd accident'
S 446 1801662300 '' 'git log --oneline -1'
F 447 tours/bridge.txt <<'FIN'
title: The Seven Bridges
price: 16
hours: 2
FIN
S 448 1801662660 '' 'git add tours/bridge.txt'
S 449 1801662840 '' 'git commit -m "Add the bridges tour"'
F 450 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 24
hours: 3
FIN
S 451 1801663200 '' 'git add tours/castle.txt'
S 452 1801663380 '' 'git commit -m "Raise the castle price to 24"'
S 453 1801663560 '' 'echo "Groups: 10 percent off" > offers.txt'
S 454 1801663740 '' 'git add offers.txt'
S 455 1801663920 '' 'echo "Seniors: 2 off" >> offers.txt'
S 456 1801664100 '' 'echo "Call the printer" > calls.txt'
S 457 1801664280 '' 'git status --short'
S 458 1801664460 '' 'git reset --hard HEAD~2'
S 459 1801664640 '' 'git status --short'
S 460 1801664820 '' 'git log --oneline -1'
S 461 1801665000 '' ls
S 462 1801665180 '' 'ls tours'
S 463 1801665360 '' 'git reflog -3'
S 464 1801665720 '' 'git branch rescue 132c0c6'
S 465 1801665900 '' 'git log --oneline -3 rescue'
S 466 1801666080 '' 'git diff --stat HEAD rescue'
S 467 1801666260 '' 'git reset --keep rescue'
S 468 1801666440 '' 'git branch -d rescue'
S 469 1801666620 '' 'cat tours/castle.txt'
S 470 1801666800 '' 'git fsck --no-progress'
S 471 1801667160 '' 'git show 79aefd4'
S 472 1801667520 '' 'git show 79aefd4 > offers.txt'
S 473 1801667700 '' 'git add offers.txt'
S 474 1801667880 '' 'git commit -m "Add the group discount"'
S 475 1801668060 '' 'git status --short'
S 476 1801668240 '' 'git log --oneline -4'
S 477 1801668420 '' ls
S 478 1801668600 '' 'cat offers.txt'
S 479 1801668780 '' 'cd ~/git-lab'
S 480 1801668960 '' 'rm -rf accident'
S 481 1801669140 '' ls
S 482 1801669320 '' 'mkdir ~/git-lab/ex3'
S 483 1801669500 '' 'cd ~/git-lab/ex3'
S 484 1801669680 '' 'git init -q .'
S 485 1801669860 '' 'echo "Bread 2" > prices.txt'
S 486 1801670040 '' 'git add prices.txt'
S 487 1801670220 '' 'git commit -q -m "Add the price list"'
S 488 1801670400 '' 'echo "Open 9 to 14" > hours.txt'
S 489 1801670580 '' 'echo "Rye 3" >> prices.txt'
S 490 1801670760 '' 'git add prices.txt'
S 491 1801670940 '' 'git commit -q -m "Add rye bred and opening hours"'
S 492 1801671120 '' 'mkdir ~/git-lab/ex4'
S 493 1801671300 '' 'cd ~/git-lab/ex4'
S 494 1801671480 '' 'git init -q .'
S 495 1801671660 '' 'echo "Welcome to the shop" > home.txt'
S 496 1801671840 '' 'git add home.txt'
S 497 1801672020 '' 'git commit -q -m "Add the home page"'
S 498 1801672200 '' 'echo "Everything at half price" > sale.txt'
S 499 1801672380 '' 'git add sale.txt'
S 500 1801672560 '' 'git commit -q -m "Announce the sale"'
S 501 1801672740 '' 'echo "Phone: 555-0100" > contact.txt'
S 502 1801672920 '' 'git add contact.txt'
S 503 1801673100 '' 'git commit -q -m "Add the contact page"'
S 504 1801673280 '' 'git log --oneline'
S 505 1801673460 '' 'mkdir ~/git-lab/ex5'
S 506 1801673640 '' 'cd ~/git-lab/ex5'
S 507 1801673820 '' 'git init -q .'
S 508 1801674000 '' 'echo "Chapter one" > story.txt'
S 509 1801674180 '' 'git add story.txt'
S 510 1801674360 '' 'git commit -q -m "Start the story"'
S 511 1801674540 '' 'echo "The door was open." >> story.txt'
S 512 1801674720 '' 'git stash push -q -m "Second line"'
S 513 1801674900 '' 'git stash drop -q'
S 514 1801675080 '' 'mkdir ~/git-lab/ex6'
S 515 1801675260 '' 'cd ~/git-lab/ex6'
S 516 1801675440 '' 'git init -q .'
S 517 1801675620 '' 'echo "Guests: 40" > plan.txt'
S 518 1801675800 '' 'git add plan.txt'
S 519 1801675980 '' 'git commit -q -m "Start the plan"'
S 520 1801676160 '' 'echo "Soup, fish, cake" > menu.txt'
S 521 1801676340 '' 'git add menu.txt'
S 522 1801676520 '' 'git commit -q -m "Add the menu"'
S 523 1801676700 '' 'echo "Table 1: family" > tables.txt'
S 524 1801676880 '' 'git add tables.txt'
S 525 1801677060 '' 'git commit -q -m "Add the tables"'
S 526 1801677240 '' 'git reset -q --hard HEAD~1'
S 527 1801677420 '' 'git reset -q --hard HEAD~1'
S 528 1801677600 '' 'echo "Music: from 9" >> plan.txt'
S 529 1801677780 '' 'git add plan.txt'
S 530 1801677960 '' 'git commit -q -m "Add the music"'
S 531 1801678140 '' 'git log --oneline'
S 532 1801678320 '' ls
S 533 1801678500 '' 'cd ~/git-lab/ex3'
S 534 1801678680 '' 'git status --short'
S 535 1801678860 '' 'git add hours.txt'
S 536 1801679040 '' 'git commit -q --amend -m "Add rye bread and opening hours"'
S 537 1801679220 '' 'git show --stat --oneline HEAD'
S 538 1801679400 '' 'git rev-list --count HEAD'
S 539 1801679580 '' 'git status --short'
S 540 1801679760 '' 'cd ~/git-lab'
S 541 1801679940 '' 'rm -rf ex3'
S 542 1801680120 '' 'cd ~/git-lab/ex4'
S 543 1801680480 '' 'git revert --no-edit e48cc2b'
S 544 1801680660 '' 'git log --oneline'
S 545 1801680840 '' ls
S 546 1801681020 '' 'cd ~/git-lab'
S 547 1801681200 '' 'rm -rf ex4'
S 548 1801681380 '' 'cd ~/git-lab/ex5'
S 549 1801681560 '' 'git stash list'
S 550 1801681740 '' 'git fsck --no-progress'
S 551 1801682280 '' 'git show --stat --format=%s a66801a'
S 552 1801682820 '' 'git stash apply --quiet a66801a'
S 553 1801683000 '' 'cat story.txt'
S 554 1801683180 '' 'git add story.txt'
S 555 1801683360 '' 'git commit -m "Open the door"'
S 556 1801683540 '' 'cd ~/git-lab'
S 557 1801683720 '' 'rm -rf ex5'
S 558 1801683900 '' 'cd ~/git-lab/ex6'
S 559 1801684080 '' 'git reflog'
S 560 1801684440 '' 'git show --stat --oneline 5007713'
S 561 1801684800 '' 'git branch old 5007713'
S 562 1801684980 '' 'git restore --source=old menu.txt tables.txt'
S 563 1801685160 '' 'git status --short'
S 564 1801685340 '' 'git add menu.txt tables.txt'
S 565 1801685520 '' 'git commit -m "Bring back the menu and the tables"'
S 566 1801685700 '' 'git branch -D old'
S 567 1801685880 '' 'git log --oneline'
S 568 1801686060 '' 'cat plan.txt'
S 569 1801686240 '' 'cd ~/git-lab'
S 570 1801686420 '' 'rm -rf ex6'
S 571 1801686600 '' ls
S 572 1801814580 '' 'cd ~/git-lab'
S 573 1801814760 '' 'cp -r city-tours branches'
S 574 1801814940 '' 'cd branches'
S 575 1801815120 '' 'git status --short'
S 576 1801815300 '' 'git log --oneline -1'
S 577 1801815480 '' 'git switch -c autumn'
S 578 1801815660 '' 'git branch'
F 579 tours/leaves.txt <<'FIN'
title: Autumn Leaves
price: 14
hours: 2
FIN
S 580 1801816020 '' 'git add tours/leaves.txt'
S 581 1801816200 '' 'git commit -q -m "Add the autumn leaves tour"'
S 582 1801816380 '' 'git log --oneline -2'
F 583 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 22
hours: 2
FIN
S 584 1801816740 '' 'git add tours/castle.txt'
S 585 1801816920 '' 'git commit -q -m "Shorten the castle tour"'
S 586 1801817100 '' 'git switch main'
S 587 1801817280 '' 'ls tours'
S 588 1801817460 '' 'cat tours/castle.txt'
S 589 1801817640 '' 'git switch autumn'
S 590 1801817820 '' 'ls tours'
S 591 1801818000 '' 'git switch -q main'
S 592 1801818180 '' 'git log --oneline --graph --all -4'
S 593 1801818360 '' 'echo "Ask about umbrellas" > notes.txt'
S 594 1801818540 '' 'git switch autumn'
S 595 1801818720 '' 'git status --short'
S 596 1801818900 '' 'git switch -q main'
S 597 1801819080 '' 'echo "guide: Ana" >> tours/castle.txt'
S 598 1801819260 '' 'git switch autumn'
S 599 1801819440 '' 'git branch --show-current'
S 600 1801819620 '' 'git restore tours/castle.txt'
S 601 1801819800 '' 'rm notes.txt'
S 602 1801819980 '' 'git status --short'
S 603 1801820160 '' 'git switch --detach HEAD~2'
S 604 1801820340 '' 'git log --oneline -1'
S 605 1801820520 '' 'git branch'
S 606 1801820700 '' 'grep Phone booking.txt'
S 607 1801820880 '' 'echo "Ideas for spring" > spring.txt'
S 608 1801821060 '' 'git add spring.txt'
S 609 1801821240 '' 'git commit -q -m "Start the spring list"'
S 610 1801821420 '' 'git log --oneline -2'
S 611 1801821600 '' 'git switch main'
S 612 1801821780 '' 'git log --oneline --all -5'
S 613 1801822140 '' 'git branch spring 04bd7d9'
S 614 1801822320 '' 'git log --oneline -2 spring'
S 615 1801822500 '' 'git switch -q -c emergency'
S 616 1801822680 '' 'echo "Emergency phone: 555-0199" > emergency.txt'
S 617 1801822860 '' 'git add emergency.txt'
S 618 1801823040 '' 'git commit -q -m "Add the emergency phone"'
S 619 1801823220 '' 'git switch main'
S 620 1801823400 '' 'git log --oneline main..emergency'
S 621 1801823580 '' 'git merge emergency'
S 622 1801823760 '' 'git log --oneline -2'
S 623 1801823940 '' 'git branch -d emergency'
S 624 1801824120 '' 'git log --oneline main..autumn'
S 625 1801824300 '' 'git diff --stat main...autumn'
S 626 1801824480 '' 'git merge --no-edit autumn'
S 627 1801824660 '' 'git log --oneline --graph -5'
S 628 1801824840 '' 'ls . tours'
S 629 1801825020 '' 'git show --no-patch --format="%h %s%nparents: %p" HEAD'
S 630 1801825200 '' 'git branch -d autumn'
S 631 1801825380 '' 'git branch'
S 632 1801825560 '' 'git switch -q -c leo-price'
F 633 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 24
hours: 3
FIN
S 634 1801825920 '' 'git add tours/harbor.txt'
S 635 1801826100 '' 'git commit -q -m "Raise the harbor price to 24"'
S 636 1801826280 '' 'git switch main'
F 637 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 638 1801826640 '' 'git add tours/harbor.txt'
S 639 1801826820 '' 'git commit -q -m "Raise the harbor price to 22"'
S 640 1801827000 '' 'git log --oneline --graph --all -3'
S 641 1801827180 '' 'git merge leo-price'
S 642 1801827360 '' 'git status --short'
S 643 1801827540 '' 'cat tours/harbor.txt'
S 644 1801827720 '' 'git merge --abort'
S 645 1801827900 '' 'git status --short'
S 646 1801828080 '' 'git log --oneline -1'
S 647 1801828260 '' 'git config --global merge.conflictStyle zdiff3'
S 648 1801828440 '' 'git merge leo-price'
S 649 1801828620 '' 'cat tours/harbor.txt'
F 650 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 24
hours: 3
FIN
S 651 1801828980 '' 'git diff --check'
S 652 1801829160 '' 'git add tours/harbor.txt'
S 653 1801829340 '' 'git status --short'
S 654 1801829520 '' 'git commit --no-edit'
S 655 1801829700 '' 'git log --oneline --graph -4'
S 656 1801829880 '' 'git branch -d leo-price'
S 657 1801830060 '' 'git branch -d spring'
S 658 1801830240 '' 'git branch'
S 659 1801830420 '' 'git branch -D spring'
S 660 1801830600 '' 'git branch'
S 661 1801830960 '' 'git branch spring 04bd7d9'
S 662 1801831140 '' 'git log --oneline -1 spring'
S 663 1801831320 '' 'cd ~/git-lab'
S 664 1801831500 '' 'rm -rf branches'
S 665 1801831680 '' ls
S 666 1801831860 '' 'cd ~/git-lab'
S 667 1801832040 '' 'cp -r city-tours conflicts'
S 668 1801832220 '' 'cd conflicts'
S 669 1801832400 '' 'git switch -c leo'
F 670 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 18
hours: 3
FIN
S 671 1801832760 '' 'git add tours/old-town.txt'
S 672 1801832940 '' 'git commit -q -m "Make the old town tour longer"'
S 673 1801833120 '' 'git rm -q tours/castle.txt'
S 674 1801833300 '' 'git commit -q -m "Remove the castle tour"'
F 675 tours/night.txt <<'FIN'
title: Ghosts of the Old Town
price: 17
hours: 2
FIN
S 676 1801833660 '' 'git add tours/night.txt'
S 677 1801833840 '' 'git commit -q -m "Add a ghost tour"'
S 678 1801834020 '' 'git log --oneline -4'
S 679 1801834200 '' 'git switch main'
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
S 683 1801834920 '' 'git add tours/old-town.txt'
S 684 1801835100 '' 'git commit -q -m "Raise the old town price to 20"'
S 685 1801835280 '' 'git add tours/castle.txt'
S 686 1801835460 '' 'git commit -q -m "Raise the castle price to 25"'
S 687 1801835640 '' 'git add tours/night.txt'
S 688 1801835820 '' 'git commit -q -m "Add a night photo tour"'
S 689 1801836000 '' 'git log --oneline --graph --all -7'
S 690 1801836180 '' 'git merge leo'
S 691 1801836360 '' 'git status --short'
S 692 1801836540 '' 'cat tours/old-town.txt'
F 693 tours/old-town.txt <<'FIN'
title: Old Town Walk
price: 20
hours: 3
FIN
S 694 1801836900 '' 'git add tours/old-town.txt'
S 695 1801837080 '' 'git status --short'
S 696 1801837260 '' 'git log --oneline main..leo -- tours/castle.txt'
S 697 1801837440 '' 'git log --oneline leo..main -- tours/castle.txt'
S 698 1801837620 '' 'git rm -q tours/castle.txt'
S 699 1801837800 '' 'git status --short'
S 700 1801837980 '' 'cat tours/night.txt'
S 701 1801838160 '' 'git restore --ours tours/night.txt'
S 702 1801838340 '' 'git show leo:tours/night.txt > tours/ghosts.txt'
S 703 1801838520 '' 'cat tours/night.txt tours/ghosts.txt'
S 704 1801838700 '' 'git add tours/night.txt tours/ghosts.txt'
S 705 1801838880 '' 'git status --short'
S 706 1801839060 '' 'git diff --check --staged'
S 707 1801839240 '' 'git commit --no-edit'
S 708 1801839420 '' 'git status --short'
S 709 1801839600 '' 'git log --oneline --graph -8'
S 710 1801839780 '' 'ls tours'
S 711 1801839960 '' 'cat tours/old-town.txt'
S 712 1801840140 '' 'git branch -d leo'
S 713 1801840500 '' 'cd ~/git-lab'
S 714 1801840680 '' 'rm -rf conflicts'
S 715 1801840860 '' ls
S 716 1801841040 '' 'mkdir ~/git-lab/ex3'
S 717 1801841220 '' 'cd ~/git-lab/ex3'
S 718 1801841400 '' 'git init -q .'
S 719 1801841580 '' 'echo "Bread 2" > prices.txt'
S 720 1801841760 '' 'git add prices.txt'
S 721 1801841940 '' 'git commit -q -m "Add the price list"'
S 722 1801842120 '' 'echo "Open 9 to 14" > hours.txt'
S 723 1801842300 '' 'git add hours.txt'
S 724 1801842480 '' 'git commit -q -m "Add the opening hours"'
S 725 1801842660 '' 'echo "Idea: online shop" > shop.txt'
S 726 1801842840 '' 'git add shop.txt'
S 727 1801843020 '' 'git commit -q -m "Start the online shop"'
S 728 1801843200 '' 'echo "Pay by card" >> shop.txt'
S 729 1801843380 '' 'git add shop.txt'
S 730 1801843560 '' 'git commit -q -m "Accept cards in the shop"'
S 731 1801843740 '' 'mkdir ~/git-lab/ex4'
S 732 1801843920 '' 'cd ~/git-lab/ex4'
S 733 1801844100 '' 'git init -q .'
S 734 1801844280 '' 'printf "Soup 5\nFish 12\nCake 4\n" > menu.txt'
S 735 1801844460 '' 'git add menu.txt'
S 736 1801844640 '' 'git commit -q -m "Add the menu"'
S 737 1801844820 '' 'printf "Soup 5\nFish 14\nCake 4\n" > menu.txt'
S 738 1801845000 '' 'git commit -q -a -m "Raise the fish price to 14"'
S 739 1801845180 '' 'printf "Soup 5\nFish 14, with rice\nCake 4\n" > menu.txt'
S 740 1801845360 '' 'git commit -q -a -m "Serve the fish with rice"'
S 741 1801845540 '' 'mkdir ~/git-lab/ex5'
S 742 1801845720 '' 'cd ~/git-lab/ex5'
S 743 1801845900 '' 'git init -q .'
S 744 1801846080 '' 'echo "Chapter one" > book.txt'
S 745 1801846260 '' 'git add book.txt'
S 746 1801846440 '' 'git commit -q -m "Start the book"'
S 747 1801846620 '' 'git switch -q -c ending'
S 748 1801846800 '' 'echo "They all go home." >> book.txt'
S 749 1801846980 '' 'git commit -q -a -m "Write the ending"'
S 750 1801847160 '' 'git switch -q main'
S 751 1801847340 '' 'git branch -q -D ending'
S 752 1801847520 '' 'mkdir ~/git-lab/ex6'
S 753 1801847700 '' 'cd ~/git-lab/ex6'
S 754 1801847880 '' 'git init -q .'
S 755 1801848060 '' 'echo "Party: June 5" > plan.txt'
S 756 1801848240 '' 'git add plan.txt'
S 757 1801848420 '' 'git commit -q -m "Start the plan"'
S 758 1801848600 '' 'git switch -q -c leo'
S 759 1801848780 '' 'echo "Party: June 12" > plan.txt'
S 760 1801848960 '' 'git commit -q -a -m "Move the party to June 12"'
S 761 1801849140 '' 'git switch -q main'
S 762 1801849320 '' 'echo "Party: June 19" > plan.txt'
S 763 1801849500 '' 'git commit -q -a -m "Move the party to June 19"'
S 764 1801849680 '' 'git merge leo'
S 765 1801849860 '' 'git add .'
S 766 1801850040 '' 'git commit -q -m "Merge branch '"'"'leo'"'"'"'
S 767 1801850220 '' 'echo "Music: Ana" > music.txt'
S 768 1801850400 '' 'git add music.txt'
S 769 1801850580 '' 'git commit -q -m "Add the music"'
S 770 1801850760 '' 'git status --short'
S 771 1801850940 '' 'cd ~/git-lab/ex3'
S 772 1801851120 '' 'git branch shop'
S 773 1801851300 '' 'git reset --keep HEAD~2'
S 774 1801851480 '' 'git log --oneline --graph --all'
S 775 1801851660 '' ls
S 776 1801851840 '' 'git switch -q shop'
S 777 1801852020 '' ls
S 778 1801852200 '' 'cd ~/git-lab'
S 779 1801852380 '' 'rm -rf ex3'
S 780 1801852560 '' 'cd ~/git-lab/ex4'
S 781 1801852740 '' 'git log --oneline'
S 782 1801853100 '' 'git revert --no-edit 8cef741'
S 783 1801853280 '' 'git status --short'
S 784 1801853460 '' 'cat menu.txt'
S 785 1801853640 '' 'printf "Soup 5\nFish 12, with rice\nCake 4\n" > menu.txt'
S 786 1801853820 '' 'git diff --check'
S 787 1801854000 '' 'git add menu.txt'
S 788 1801854180 '' 'git revert --continue --no-edit'
S 789 1801854360 '' 'git log --oneline'
S 790 1801854540 '' 'cat menu.txt'
S 791 1801854720 '' 'cd ~/git-lab'
S 792 1801854900 '' 'rm -rf ex4'
S 793 1801855080 '' 'cd ~/git-lab/ex5'
S 794 1801855260 '' 'git reflog --no-decorate'
S 795 1801855620 '' 'git branch ending 1a25eac'
S 796 1801855800 '' 'git log --oneline --graph --all'
S 797 1801855980 '' 'git merge ending'
S 798 1801856160 '' 'git branch -d ending'
S 799 1801856340 '' 'cat book.txt'
S 800 1801856520 '' 'cd ~/git-lab'
S 801 1801856700 '' 'rm -rf ex5'
S 802 1801856880 '' 'cd ~/git-lab/ex6'
S 803 1801857060 '' 'git grep -n -E "^(<<<<<<<|=======|>>>>>>>)"'
S 804 1801857240 '' 'cat plan.txt'
S 805 1801857420 '' 'git log --oneline --graph'
S 806 1801857600 '' 'echo "Party: June 19" > plan.txt'
S 807 1801857780 '' 'git grep -c -E "^(<<<<<<<|=======|>>>>>>>)"'
S 808 1801857960 '' 'git diff --stat'
S 809 1801858140 '' 'git add plan.txt'
S 810 1801858320 '' 'git commit -m "Remove the conflict markers from the plan"'
S 811 1801858500 '' 'cd ~/git-lab'
S 812 1801858680 '' 'rm -rf ex6'
S 813 1801858860 '' ls
S 814 1802073780 '' 'cd ~/git-lab'
S 815 1802073960 '' 'git init -q --bare server.git'
S 816 1802074140 '' 'cp -r city-tours maya'
S 817 1802074320 '' 'cd maya'
S 818 1802074500 '' 'git remote add origin ../server.git'
S 819 1802074680 '' 'git remote -v'
S 820 1802074860 '' 'git push -u origin main'
S 821 1802075040 '' 'git status'
S 822 1802075220 '' 'git branch -a'
S 823 1802075400 '' 'cd ~/git-lab'
S 824 1802075580 '' 'git --git-dir=server.git log --oneline --no-decorate -2'
S 825 1802075760 '' 'git clone server.git leo'
S 826 1802075940 '' 'cd leo'
S 827 1802076120 '' ls
S 828 1802076300 '' 'git branch -a'
S 829 1802076480 '' 'git remote -v'
S 830 1802076660 '' 'git config user.name "Leo Rivas"'
S 831 1802076840 '' 'git config user.email "leo@example.com"'
F 832 tours/river.txt <<'FIN'
title: River Cruise
price: 28
hours: 1
FIN
S 833 1802077200 '' 'git add tours/river.txt'
S 834 1802077380 '' 'git commit -q -m "Add the river cruise"'
S 835 1802077560 '' 'git status -sb'
S 836 1802077740 '' 'git push'
S 837 1802077920 '' 'cd ../maya'
S 838 1802078100 '' 'git status -sb'
S 839 1802078280 '' 'git fetch'
S 840 1802078460 '' 'git status -sb'
S 841 1802078640 '' 'git log --oneline main..origin/main'
S 842 1802078820 '' 'ls tours'
S 843 1802079000 '' 'git merge origin/main'
S 844 1802079180 '' 'git config --global pull.ff only'
S 845 1802079360 '' 'cd ../leo'
S 846 1802079540 '' 'echo "Meeting point: main square" > meeting.txt'
S 847 1802079720 '' 'git add meeting.txt'
S 848 1802079900 '' 'git commit -q -m "Add the meeting point"'
S 849 1802080080 '' 'git push -q'
S 850 1802080260 '' 'cd ../maya'
S 851 1802080440 '' 'git pull'
S 852 1802080620 '' 'cd ../leo'
S 853 1802080800 '' 'echo "guide: Leo" >> tours/river.txt'
S 854 1802080980 '' 'git commit -q -a -m "Name the river guide"'
S 855 1802081160 '' 'git push -q'
S 856 1802081340 '' 'cd ../maya'
F 857 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 858 1802081700 '' 'git commit -q -a -m "Raise the harbor price to 22"'
S 859 1802081880 '' 'git status -sb'
S 860 1802082060 '' 'git push'
S 861 1802082240 '' 'git fetch'
S 862 1802082420 '' 'git status -sb'
S 863 1802082600 '' 'git log --oneline --graph --all -3'
S 864 1802082780 '' 'git diff --stat main...origin/main'
S 865 1802082960 '' 'git merge --no-edit origin/main'
S 866 1802083140 '' 'git push'
S 867 1802083320 '' 'git switch -c autumn'
F 868 tours/leaves.txt <<'FIN'
title: Autumn Leaves
price: 14
hours: 2
FIN
S 869 1802083680 '' 'git add tours/leaves.txt'
S 870 1802083860 '' 'git commit -q -m "Add the autumn leaves tour"'
S 871 1802084040 '' 'git push -u origin autumn'
S 872 1802084220 '' 'cd ../leo'
S 873 1802084400 '' 'git fetch'
S 874 1802084580 '' 'git branch'
S 875 1802084760 '' 'git switch autumn'
S 876 1802084940 '' 'echo "guide: Leo" >> tours/leaves.txt'
S 877 1802085120 '' 'git commit -q -a -m "Name the autumn guide"'
S 878 1802085300 '' 'git push -q'
S 879 1802085480 '' 'cd ../maya'
S 880 1802085660 '' 'git pull -q'
S 881 1802085840 '' 'git log --oneline -2'
S 882 1802086020 '' 'git switch main'
S 883 1802086200 '' 'git merge -q autumn'
S 884 1802086380 '' 'git push -q'
S 885 1802086560 '' 'git push origin --delete autumn'
S 886 1802086740 '' 'git branch -d autumn'
S 887 1802086920 '' 'cd ../leo'
S 888 1802087100 '' 'git switch -q main'
S 889 1802087280 '' 'git pull -q'
S 890 1802087460 '' 'git fetch --prune'
S 891 1802087640 '' 'git branch -vv'
S 892 1802087820 '' 'git branch -d autumn'
S 893 1802088000 '' 'cd ~/git-lab'
S 894 1802088180 '' 'rm -rf server.git maya leo'
S 895 1802088360 '' ls
S 896 1802088540 '' 'cd ~/git-lab'
S 897 1802088720 '' 'git clone -q --bare city-tours server.git'
S 898 1802088900 '' 'git clone -q server.git maya'
S 899 1802089080 '' 'git clone -q server.git leo'
S 900 1802089260 '' ls
S 901 1802089440 '' 'cd leo'
S 902 1802089620 '' 'git config user.name "Leo Rivas"'
S 903 1802089800 '' 'git config user.email "leo@example.com"'
F 904 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 24
hours: 3
FIN
F 905 tours/river.txt <<'FIN'
title: River Cruise
price: 28
hours: 1
FIN
S 906 1802090340 '' 'git commit -q -a -m "Raise the harbor price to 24"'
S 907 1802090520 '' 'git add tours/river.txt'
S 908 1802090700 '' 'git commit -q -m "Add the river cruise"'
S 909 1802090880 '' 'git status -sb'
S 910 1802091060 '' 'git log --oneline origin/main..main'
S 911 1802091240 '' 'cd ../maya'
F 912 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 913 1802091600 '' 'git commit -q -a -m "Raise the harbor price to 22"'
S 914 1802091780 '' 'git push'
S 915 1802091960 '' 'cd ../leo'
S 916 1802092140 '' 'git push'
S 917 1802092320 '' 'git fetch'
S 918 1802092500 '' 'git status -sb'
S 919 1802092680 '' 'git log --format="%h %an: %s" main..origin/main'
S 920 1802092860 '' 'git diff --stat main...origin/main'
S 921 1802093040 '' 'git merge origin/main'
S 922 1802093220 '' 'git status --short'
S 923 1802093400 '' 'cat tours/harbor.txt'
F 924 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 23
hours: 3
FIN
S 925 1802093760 '' 'git diff --check'
S 926 1802093940 '' 'git add tours/harbor.txt'
S 927 1802094120 '' 'git commit -q --no-edit'
S 928 1802094300 '' 'git push'
S 929 1802094480 '' 'cd ../maya'
S 930 1802094660 '' 'git pull -q'
S 931 1802094840 '' 'echo "Meeting point: main square" > meeting.txt'
S 932 1802095020 '' 'git add meeting.txt'
S 933 1802095200 '' 'git commit -q -m "Add the meeting point"'
S 934 1802095380 '' 'echo "Call Ana on Tuesday" > notes.txt'
S 935 1802095560 '' 'git status -sb'
S 936 1802095740 '' 'git push -q'
S 937 1802095920 '' 'git status -sb'
S 938 1802096100 '' 'cd ~/git-lab'
S 939 1802096280 '' 'rm -rf maya'
S 940 1802096460 '' 'git clone -q server.git maya'
S 941 1802096640 '' 'cd maya'
S 942 1802096820 '' ls
S 943 1802097000 '' 'git status -sb'
S 944 1802097180 '' 'git log --graph --format="%an: %s" -6'
S 945 1802097360 '' 'cat tours/harbor.txt'
S 946 1802097540 '' 'git rev-parse main'
S 947 1802097720 '' 'cd ../leo'
S 948 1802097900 '' 'git pull -q'
S 949 1802098080 '' 'git rev-parse main'
S 950 1802098260 '' 'cd ~/git-lab'
S 951 1802098440 '' 'git --git-dir=server.git rev-parse main'
S 952 1802098620 '' 'cd ~/git-lab'
S 953 1802098800 '' 'rm -rf server.git maya leo'
S 954 1802098980 '' ls
S 955 1802099160 '' 'mkdir ~/git-lab/ex3'
S 956 1802099340 '' 'cd ~/git-lab/ex3'
S 957 1802099520 '' 'git init -q --bare server.git'
S 958 1802099700 '' 'cp -r ../city-tours maya'
S 959 1802099880 '' 'cd maya'
S 960 1802100060 '' 'git remote add origin ../sever.git'
S 961 1802100240 '' 'mkdir ~/git-lab/ex4'
S 962 1802100420 '' 'cd ~/git-lab/ex4'
S 963 1802100600 '' 'git init -q start'
S 964 1802100780 '' 'cd start'
S 965 1802100960 '' 'printf "Mon Ana\nTue Leo\nWed Ana\nThu Leo\n" > week.txt'
S 966 1802101140 '' 'git add week.txt'
S 967 1802101320 '' 'git commit -q -m "Add the shifts"'
S 968 1802101500 '' 'cd ..'
S 969 1802101680 '' 'git clone -q --bare start server.git'
S 970 1802101860 '' 'git clone -q server.git leo'
S 971 1802102040 '' 'git clone -q server.git maya'
S 972 1802102220 '' 'cd leo'
S 973 1802102400 '' 'printf "Mon Eva\nTue Leo\nWed Ana\nThu Leo\n" > week.txt'
S 974 1802102580 '' 'git commit -q -a -m "Give Monday to Eva"'
S 975 1802102760 '' 'git push -q'
S 976 1802102940 '' 'cd ../maya'
S 977 1802103120 '' 'printf "Mon Ana\nTue Leo\nWed Ana\nThu Eva\n" > week.txt'
S 978 1802103300 '' 'mkdir ~/git-lab/ex5'
S 979 1802103480 '' 'cd ~/git-lab/ex5'
S 980 1802103660 '' 'git clone -q --bare ../city-tours server.git'
S 981 1802103840 '' 'git clone -q server.git maya'
S 982 1802104020 '' 'cd maya'
S 983 1802104200 '' 'echo "Idea: online shop" > shop.txt'
S 984 1802104380 '' 'git add shop.txt'
S 985 1802104560 '' 'git commit -q -m "Start the online shop"'
S 986 1802104740 '' 'git push -q'
S 987 1802104920 '' 'mkdir ~/git-lab/ex6'
S 988 1802105100 '' 'cd ~/git-lab/ex6'
S 989 1802105280 '' 'git clone -q --bare ../city-tours server.git'
S 990 1802105460 '' 'git clone -q server.git maya'
S 991 1802105640 '' 'git clone -q server.git leo'
S 992 1802105820 '' 'cd maya'
S 993 1802106000 '' 'echo "Winter: 10 to 17" > winter.txt'
S 994 1802106180 '' 'git add winter.txt'
S 995 1802106360 '' 'git commit -q -m "Add the winter hours"'
S 996 1802106540 '' 'git push -q'
S 997 1802106720 '' 'cd ../leo'
S 998 1802106900 '' 'echo "Parking behind the office" > parking.txt'
S 999 1802107080 '' 'git add parking.txt'
S 1000 1802107260 '' 'git commit -q -m "Add the parking note"'
S 1001 1802107440 '' 'git push -q --force'
S 1002 1802107620 '' 'cd ~/git-lab/ex3/maya'
S 1003 1802107800 '' 'git push -u origin main'
S 1004 1802107980 '' 'git remote -v'
S 1005 1802108160 '' 'git remote set-url origin ../server.git'
S 1006 1802108340 '' 'git push -u origin main'
S 1007 1802108520 '' 'git status -sb'
S 1008 1802108700 '' 'cd ~/git-lab'
S 1009 1802108880 '' 'rm -rf ex3'
S 1010 1802109060 '' 'cd ~/git-lab/ex4/maya'
S 1011 1802109240 '' 'git pull'
S 1012 1802109420 '' 'git stash push -q'
S 1013 1802109600 '' 'git pull -q'
S 1014 1802109780 '' 'git stash pop --quiet'
S 1015 1802109960 '' 'cat week.txt'
S 1016 1802110140 '' 'git commit -q -a -m "Give Thursday to Eva"'
S 1017 1802110320 '' 'git push -q'
S 1018 1802110500 '' 'git status -sb'
S 1019 1802110680 '' 'cd ~/git-lab'
S 1020 1802110860 '' 'rm -rf ex4'
S 1021 1802111040 '' 'cd ~/git-lab/ex5/maya'
S 1022 1802111220 '' 'git switch -q -c shop'
S 1023 1802111400 '' 'git push -q -u origin shop'
S 1024 1802111580 '' 'git switch -q main'
S 1025 1802111760 '' 'git revert --no-edit HEAD'
S 1026 1802111940 '' 'git push -q'
S 1027 1802112120 '' 'git branch -vv'
S 1028 1802112300 '' ls
S 1029 1802112480 '' 'git switch -q shop'
S 1030 1802112660 '' 'git merge -q main'
S 1031 1802112840 '' 'git revert --no-edit HEAD'
S 1032 1802113020 '' ls
S 1033 1802113200 '' 'git push -q'
S 1034 1802113380 '' 'cd ~/git-lab'
S 1035 1802113560 '' 'rm -rf ex5'
S 1036 1802113740 '' 'cd ~/git-lab/ex6/maya'
S 1037 1802113920 '' 'git --git-dir=../server.git log --oneline -2'
S 1038 1802114100 '' 'git fetch'
S 1039 1802114280 '' 'git status -sb'
S 1040 1802114460 '' 'git log --oneline origin/main..main'
S 1041 1802114640 '' 'git merge -q --no-edit origin/main'
S 1042 1802114820 '' 'git push -q'
S 1043 1802115000 '' 'git log --oneline --graph --no-decorate -4'
S 1044 1802115180 '' ls
S 1045 1802115360 '' 'cd ~/git-lab'
S 1046 1802115540 '' 'rm -rf ex6'
S 1047 1802115720 '' ls
S 1048 1802332980 '' 'ls ~/.ssh'
C 1049 1802333160 '|a long pass phrase|a long pass phrase' 'ssh-keygen -t ed25519 -C "laptop"'
S 1050 1802333340 '' 'ls ~/.ssh'
S 1051 1802333520 '' 'cat ~/.ssh/id_ed25519.pub'
H 1052 1802333700 '' gh-key
C 1053 1802333880 'yes|a long pass phrase' 'ssh -T git@github.com'
S 1054 1802334060 '' 'eval "$(ssh-agent -s)"'
C 1055 1802334240 'a long pass phrase' ssh-add
S 1056 1802334420 '' 'ssh -T git@github.com'
C 1057 1802334600 yes 'ssh -T -p 443 git@ssh.github.com'
S 1058 1802334780 '' 'printf '"'"'%s\n'"'"' "Host github.com" "  Hostname ssh.github.com" \
"  Port 443" "  User git" >> ~/.ssh/config'
S 1059 1802334960 '' 'cat ~/.ssh/config'
H 1060 1802335140 '' 'rm ~/.ssh/config'
S 1061 1802335320 '' 'cd ~/git-lab/city-tours'
S 1062 1802335500 '' 'git rev-parse --show-object-format'
S 1063 1802335680 '' 'cd ~/git-lab/city-tours'
S 1064 1802335860 '' 'git status -sb'
S 1065 1802336040 '' 'git log --oneline --no-decorate'
S 1066 1802336220 '' 'git log --all --name-only --format= | sort -u'
S 1067 1802336400 '' 'git log --all --format='"'"'%an <%ae>%n%cn <%ce>'"'"' | sort -u'
S 1068 1802336580 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1069 1802336760 '' 'git config user.email'
H 1070 1802336940 '' 'gh-new city-tours'
S 1071 1802337120 '' 'git remote add origin \
git@github.com:maya-example/city-tours.git'
S 1072 1802337300 '' 'git remote -v'
S 1073 1802337480 '' 'git push -u origin main'
S 1074 1802337660 '' 'git status -sb'
F 1075 README.md <<'FIN'
# City Tours

Guided tours of the city, one text file per tour.

- `tours/`: title, price, and hours of each tour
- `booking.txt`: phone number and cancellation policy
FIN
S 1076 1802338020 '' 'git add README.md'
S 1077 1802338200 '' 'git commit -q -m "Add a README"'
S 1078 1802338380 '' 'git log --format='"'"'%an <%ae>'"'"' -1'
S 1079 1802338560 '' 'git push'
S 1080 1802338740 '' 'cd ~/git-lab'
S 1081 1802338920 '' 'git clone git@github.com:maya-example/city-tours.git check'
S 1082 1802339100 '' 'cd check'
S 1083 1802339280 '' 'git log --oneline -3'
S 1084 1802339460 '' ls
S 1085 1802339640 '' 'git log --format='"'"'%h %ae'"'"' -2'
S 1086 1802339820 '' 'git -C ../city-tours status -sb'
S 1087 1802340000 '' 'cd ~/git-lab'
S 1088 1802340180 '' 'rm -rf check'
S 1089 1802340360 '' ls
S 1090 1802340540 '' 'mkdir ~/git-lab/ex3'
S 1091 1802340720 '' 'cd ~/git-lab/ex3'
S 1092 1802340900 '' 'git init -q .'
S 1093 1802341080 '' 'git config user.email "maya.torres@home.example"'
S 1094 1802341260 '' 'echo "Bus stop: Main Square" > bus.txt'
S 1095 1802341440 '' 'git add bus.txt'
S 1096 1802341620 '' 'git commit -q -m "Add the bus stop"'
S 1097 1802341800 '' 'git config user.email "maya@example.com"'
S 1098 1802341980 '' 'echo "Tram stop: Old Bridge" > tram.txt'
S 1099 1802342160 '' 'git add tram.txt'
S 1100 1802342340 '' 'git commit -q -m "Add the tram stop"'
S 1101 1802342520 '' 'git config user.email \
"12345678+maya-example@users.noreply.github.com"'
S 1102 1802342700 '' 'echo "Taxi stand: Harbor" > taxi.txt'
S 1103 1802342880 '' 'git add taxi.txt'
S 1104 1802343060 '' 'git commit -q -m "Add the taxi stand"'
S 1105 1802343240 '' 'cd ~/git-lab'
S 1106 1802343420 '' 'git clone -q git@github.com:maya-example/city-tours.git ex4'
S 1107 1802343600 '' 'cd ex4'
S 1108 1802343780 '' 'mkdir ~/git-lab/ex5'
S 1109 1802343960 '' 'cd ~/git-lab/ex5'
S 1110 1802344140 '' 'git init -q web'
S 1111 1802344320 '' 'cd web'
S 1112 1802344500 '' 'echo "Example license text" > LICENSE'
S 1113 1802344680 '' 'git add LICENSE'
S 1114 1802344860 '' 'git commit -q -m "Initial commit"'
S 1115 1802345040 '' 'cd ..'
S 1116 1802345220 '' 'git clone -q --bare web server.git'
S 1117 1802345400 '' 'git clone -q ../city-tours mine'
S 1118 1802345580 '' 'cd mine'
S 1119 1802345760 '' 'git remote remove origin'
S 1120 1802345940 '' 'git remote add origin ../server.git'
S 1121 1802346120 '' 'mkdir ~/git-lab/ex6'
S 1122 1802346300 '' 'cd ~/git-lab/ex6'
S 1123 1802346480 '' 'git init -q --bare server.git'
S 1124 1802346660 '' 'git init -q --object-format=sha256 menu'
S 1125 1802346840 '' 'cd menu'
S 1126 1802347020 '' 'echo "Soup 4.50" > menu.txt'
S 1127 1802347200 '' 'git add menu.txt'
S 1128 1802347380 '' 'git commit -q -m "Add the menu"'
S 1129 1802347560 '' 'echo "Salad 5.20" >> menu.txt'
S 1130 1802347740 '' 'git commit -q -a -m "Add the salad"'
S 1131 1802347920 '' 'git remote add origin ../server.git'
S 1132 1802348100 '' 'cd ~/git-lab/ex3'
S 1133 1802348280 '' 'git log --format='"'"'%h %ae'"'"''
S 1134 1802348460 '' 'git log --all --format='"'"'%ae%n%ce'"'"' | sort -u'
S 1135 1802348640 '' 'cd ~/git-lab'
S 1136 1802348820 '' 'rm -rf ex3'
S 1137 1802349000 '' 'cd ~/git-lab/ex4'
S 1138 1802349180 '' 'git remote set-url origin \
ssh://git@ssh.github.com:443/maya-example/city-tours.git'
S 1139 1802349360 '' 'git remote get-url origin'
S 1140 1802349540 '' 'git fetch'
S 1141 1802349720 '' 'git status -sb'
S 1142 1802349900 '' 'git remote set-url origin \
git@github.com:maya-example/city-tours.git'
S 1143 1802350080 '' 'git remote get-url origin'
S 1144 1802350260 '' 'cd ~/git-lab'
S 1145 1802350440 '' 'rm -rf ex4'
S 1146 1802350620 '' 'cd ~/git-lab/ex5/mine'
S 1147 1802350800 '' 'git push -u origin main'
S 1148 1802350980 '' 'git fetch'
S 1149 1802351160 '' 'git log --oneline origin/main'
S 1150 1802351340 '' 'git merge origin/main'
S 1151 1802351520 '' 'git merge --no-edit --allow-unrelated-histories \
origin/main'
S 1152 1802351700 '' 'git push -q -u origin main'
S 1153 1802351880 '' 'git log --oneline --graph --no-decorate -4'
S 1154 1802352060 '' ls
S 1155 1802352240 '' 'cd ~/git-lab'
S 1156 1802352420 '' 'rm -rf ex5'
S 1157 1802352600 '' 'cd ~/git-lab/ex6/menu'
S 1158 1802352780 '' 'git push -u origin main'
S 1159 1802352960 '' 'git rev-parse --show-object-format'
S 1160 1802353140 '' 'git --git-dir=../server.git rev-parse --show-object-format'
S 1161 1802353320 '' 'cd ~/git-lab/ex6'
S 1162 1802353500 '' 'git init -q --bare --object-format=sha1 converted.git'
S 1163 1802353680 '' 'git -C menu fast-export --all | \
git --git-dir=converted.git fast-import --quiet'
S 1164 1802353860 '' 'git clone -q converted.git menu-sha1'
S 1165 1802354040 '' 'cd menu-sha1'
S 1166 1802354220 '' 'git log --oneline --no-decorate'
S 1167 1802354400 '' 'cat menu.txt'
S 1168 1802354580 '' 'git remote set-url origin ../server.git'
S 1169 1802354760 '' 'git push -q -u origin main'
S 1170 1802354940 '' 'git status -sb'
S 1171 1802355120 '' 'cd ~/git-lab'
S 1172 1802355300 '' 'rm -rf ex6'
S 1173 1802355480 '' ls
S 1174 1802592180 '' 'cd ~/git-lab'
S 1175 1802592360 '' 'git clone -q city-tours review'
S 1176 1802592540 '' 'cd review'
S 1177 1802592720 '' 'git switch -c updates'
F 1178 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 23
hours: 3
FIN
F 1179 tours/river.txt <<'FIN'
title: River Cruise
price: 25
hours: 1
FIN
S 1180 1802593260 '' 'echo "Lost property: ask at the office." >> booking.txt'
S 1181 1802593440 '' 'git add .'
S 1182 1802593620 '' 'git commit -q -m "Updates"'
S 1183 1802593800 '' 'git show --stat --oneline HEAD'
S 1184 1802593980 '' 'git branch before-split'
S 1185 1802594160 '' 'git reset HEAD~1'
S 1186 1802594340 '' 'git status --short'
S 1187 1802594520 '' 'git add tours/castle.txt'
S 1188 1802594700 '' 'git commit -q -m "Raise the castle price to 23"'
S 1189 1802594880 '' 'git add tours/river.txt'
S 1190 1802595060 '' 'git commit -q -m "Add the river cruise"'
S 1191 1802595240 '' 'git add booking.txt'
S 1192 1802595420 '' 'git commit -q -m "Say where lost property is kept"'
S 1193 1802595600 '' 'git log --oneline main..updates'
S 1194 1802595780 '' 'git diff before-split'
S 1195 1802595960 '' 'git branch -D before-split'
S 1196 1802596140 '' 'git log --oneline main..updates'
S 1197 1802596320 '' 'git diff --stat main...updates'
S 1198 1802596500 '' 'cd ~/git-lab'
S 1199 1802596680 '' 'rm -rf review'
S 1200 1802596860 '' ls
S 1201 1802597040 '' 'cd ~/git-lab/city-tours'
S 1202 1802597220 '' 'git switch main'
S 1203 1802597400 '' 'git pull'
S 1204 1802597580 '' 'git status --short'
S 1205 1802597760 '' 'git switch -c market'
F 1206 booking.txt <<'FIN'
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
F 1207 tours/market.txt <<'FIN'
title: Market tour
price: 12
hours: 2
start: Fountain Square
FIN
F 1208 tours/castle.txt <<'FIN'
title: Castle and Gardens
price: 20
hours: 3
FIN
S 1209 1802598480 '' 'git status --short'
S 1210 1802598660 '' 'git diff'
S 1211 1802598840 '' 'cat tours/market.txt tours/old-town.txt'
S 1212 1802599020 '' 'git restore tours/castle.txt'
F 1213 tours/market.txt <<'FIN'
title: Market tour
price: 12
hours: 2
FIN
S 1214 1802599380 '' 'git add tours/market.txt'
S 1215 1802599560 '' 'git commit -q -m "Add the market tour"'
K 1216 1802599740 's n y n' 'git add -p booking.txt'
S 1217 1802599920 '' 'git diff --staged'
S 1218 1802600100 '' 'git commit -q -m "Say that the market tour is on Saturdays"'
S 1219 1802600280 '' 'git diff --stat'
S 1220 1802600460 '' 'git restore booking.txt'
S 1221 1802600640 '' 'git status --short'
S 1222 1802600820 '' 'git log --oneline --no-decorate main..'
S 1223 1802601000 '' 'git diff --stat main...'
S 1224 1802601180 '' 'git push -u origin market'
H 1225 1802601360 '' 'gh-pr 3 market'
S 1226 1802601540 '' 'git fetch origin pull/3/head:pr-3'
S 1227 1802601720 '' 'git log --oneline --no-decorate main..pr-3'
S 1228 1802601900 '' 'git diff main...pr-3'
S 1229 1802602080 '' 'git branch -d pr-3'
F 1230 tours/market.txt <<'FIN'
title: Market Tour
price: 12
hours: 2
FIN
S 1231 1802602440 '' 'git diff'
S 1232 1802602620 '' 'git commit -q -a -m "Capitalize the market tour title"'
S 1233 1802602800 '' 'git push'
H 1234 1802602980 '' 'gh-merge 3 market "Add the market tour"'
S 1235 1802603160 '' 'git switch main'
S 1236 1802603340 '' 'git pull --prune'
S 1237 1802603520 '' 'git branch -d market'
S 1238 1802603700 '' 'git status -sb'
S 1239 1802603880 '' 'git log --oneline --no-decorate --graph -6'
S 1240 1802604060 '' 'cat tours/market.txt'
S 1241 1802604240 '' 'git branch'
S 1242 1802604420 '' 'cd ~/git-lab'
S 1243 1802604600 '' 'git clone -q --bare city-tours gifts.git'
S 1244 1802604780 '' 'git clone -q gifts.git ex3'
S 1245 1802604960 '' 'cd ex3'
S 1246 1802605140 '' 'echo "Gift cards: ask at the office." >> booking.txt'
S 1247 1802605320 '' 'git commit -q -a -m "Offer gift cards"'
S 1248 1802605500 '' 'echo "Gift cards are valid for a year." >> booking.txt'
S 1249 1802605680 '' 'git commit -q -a -m "Say how long gift cards last"'
S 1250 1802605860 '' 'git status -sb'
S 1251 1802606040 '' 'cd ~/git-lab'
S 1252 1802606220 '' 'git clone -q city-tours ex4'
S 1253 1802606400 '' 'cd ex4'
S 1254 1802606580 '' 'git switch -q -c parking'
S 1255 1802606760 '' 'echo "Parking: Mill Street" > parking.txt'
S 1256 1802606940 '' 'git add parking.txt'
S 1257 1802607120 '' 'git commit -q -m "Add the parking"'
S 1258 1802607300 '' 'echo "Free on Sundays" >> parking.txt'
S 1259 1802607480 '' 'git commit -q -a -m "Oops, forgot Sundays"'
S 1260 1802607660 '' 'git switch -q main'
S 1261 1802607840 '' 'git branch merged'
S 1262 1802608020 '' 'git branch squashed'
S 1263 1802608200 '' 'mkdir ~/git-lab/ex5'
S 1264 1802608380 '' 'cd ~/git-lab/ex5'
S 1265 1802608560 '' 'git init -q .'
F 1266 prices.txt <<'FIN'
Old Town Walk: 18
Harbor by Night: 20
Castle and Gardens: 22
Market Tour: 12
Night Walk: 16
River Cruise: 25
FIN
S 1267 1802608920 '' 'git add prices.txt'
S 1268 1802609100 '' 'git commit -q -m "Add the price list"'
S 1269 1802609280 '' 'git switch -q -c sort-prices'
F 1270 prices.txt <<'FIN'
Castle and Gardens: 22
Harbor by Night: 20
Market Tour: 12
Night Walk: 19
Old Town Walk: 18
River Cruise: 25
FIN
S 1271 1802609640 '' 'git commit -q -a -m "Sort the price list by name"'
S 1272 1802609820 '' 'cd ~/git-lab'
S 1273 1802610000 '' 'git clone -q --bare city-tours harbor.git'
S 1274 1802610180 '' 'git clone -q harbor.git leo'
S 1275 1802610360 '' 'git clone -q harbor.git ex6'
S 1276 1802610540 '' 'cd ex6'
S 1277 1802610720 '' 'git switch -q -c harbor-hours'
F 1278 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 20
hours: 4
FIN
S 1279 1802611080 '' 'git commit -q -a -m "Make the harbor tour an hour longer"'
S 1280 1802611260 '' 'git push -q -u origin harbor-hours'
S 1281 1802611440 '' 'cd ../leo'
F 1282 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 3
FIN
S 1283 1802611800 '' 'git commit -q -a -m "Raise the harbor price to 22"'
S 1284 1802611980 '' 'git push -q'
S 1285 1802612160 '' 'cd ../ex6'
S 1286 1802612340 '' 'cd ~/git-lab/ex3'
S 1287 1802612520 '' 'git branch gift-cards'
S 1288 1802612700 '' 'git reset --keep origin/main'
S 1289 1802612880 '' 'git switch gift-cards'
S 1290 1802613060 '' 'git log --oneline main..'
S 1291 1802613240 '' 'git push -q -u origin gift-cards'
S 1292 1802613420 '' 'git status -sb'
S 1293 1802613600 '' 'git log --oneline origin/main..main'
S 1294 1802613780 '' 'cd ~/git-lab'
S 1295 1802613960 '' 'rm -rf ex3 gifts.git'
S 1296 1802614140 '' 'cd ~/git-lab/ex4'
S 1297 1802614320 '' 'git switch -q merged'
S 1298 1802614500 '' 'git merge -q --no-ff --no-edit parking'
S 1299 1802614680 '' 'git log --oneline --no-decorate --graph -3'
S 1300 1802614860 '' 'git switch -q squashed'
S 1301 1802615040 '' 'git merge --squash parking'
S 1302 1802615220 '' 'git commit -q -m "Add the parking information"'
S 1303 1802615400 '' 'git log --oneline --no-decorate -2'
S 1304 1802615580 '' 'git diff merged squashed'
S 1305 1802615760 '' 'git branch -d parking'
S 1306 1802615940 '' 'git diff squashed parking'
S 1307 1802616120 '' 'git branch -D parking'
S 1308 1802616300 '' 'cd ~/git-lab'
S 1309 1802616480 '' 'rm -rf ex4'
S 1310 1802616660 '' 'cd ~/git-lab/ex5'
S 1311 1802616840 '' 'git diff main...sort-prices'
S 1312 1802617020 '' 'git show main:prices.txt | sort > ../before.txt'
S 1313 1802617200 '' 'git show sort-prices:prices.txt | sort > ../after.txt'
S 1314 1802617380 '' 'diff ../before.txt ../after.txt'
S 1315 1802617560 '' 'cd ~/git-lab'
S 1316 1802617740 '' 'rm -rf ex5'
S 1317 1802617920 '' 'rm before.txt after.txt'
S 1318 1802618100 '' 'cd ~/git-lab/ex6'
S 1319 1802618280 '' 'git fetch -q'
S 1320 1802618460 '' 'git merge origin/main'
S 1321 1802618640 '' 'cat tours/harbor.txt'
F 1322 tours/harbor.txt <<'FIN'
title: Harbor by Night
price: 22
hours: 4
FIN
S 1323 1802619000 '' 'git add tours/harbor.txt'
S 1324 1802619180 '' 'git commit -q --no-edit'
S 1325 1802619360 '' 'git push -q'
S 1326 1802619540 '' 'git diff origin/main...harbor-hours'
S 1327 1802619720 '' 'cd ~/git-lab'
S 1328 1802619900 '' 'rm -rf ex6 leo harbor.git'
S 1329 1802620080 '' ls
