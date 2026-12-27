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
S 98 1801488240 '' 'git init .'
S 99 1801488420 '' 'cd photos'
S 100 1801488600 '' 'echo "Beach, July" > album.txt'
S 101 1801488780 '' 'git status --short'
S 102 1801488960 '' 'mkdir ~/git-lab/ex3'
S 103 1801489140 '' 'cd ~/git-lab/ex3'
S 104 1801489320 '' 'git init .'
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
S 118 1801492020 '' 'git init .'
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
S 135 1801495080 '' 'git init .'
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
S 154 1801498500 '' 'git init .'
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
S 260 1801517760 '' 'git init .'
S 261 1801517940 '' 'echo "Summer party" > poster.txt'
S 262 1801518120 '' 'git add poster.txt'
S 263 1801518300 '' 'git commit -q -m "Add the poster"'
S 264 1801518480 '' 'echo "Summer party, July 12" > poster.txt'
S 265 1801518660 '' 'echo "Band: 400" > budget.txt'
S 266 1801518840 '' 'git add .'
S 267 1801519020 '' 'mkdir ~/git-lab/ex4'
S 268 1801519200 '' 'cd ~/git-lab/ex4'
S 269 1801519380 '' 'git init .'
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
S 281 1801521540 '' 'git init .'
S 282 1801521720 '' 'echo "Closed on Mondays" > notice.txt'
S 283 1801521900 '' 'git add notice.txt'
S 284 1801522080 '' 'git commit -q -m "Add the notice"'
S 285 1801522260 '' 'echo "Closed on Tuesdays" > notice.txt'
S 286 1801522440 '' 'git add notice.txt'
S 287 1801522620 '' 'echo "Closed on Tuesdays and Sundays" > notice.txt'
S 288 1801522800 '' 'git commit -q -m "Update the closing days"'
S 289 1801522980 '' 'mkdir ~/git-lab/ex6'
S 290 1801523160 '' 'cd ~/git-lab/ex6'
S 291 1801523340 '' 'git init .'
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
