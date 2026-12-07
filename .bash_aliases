# aliases
# updated 06 Dec 2026
alias batterup='iru-bat -u'	# update bat
alias bb='bat -b'	# bat with line numbers on non-blank lines
alias bp='bat -p'	# bat plain style without line numbers
alias bpp='bat -pp'	# bat plain style without line numbers or paging like cat
alias chkcmd="type -t"	# Check if a command is alias, builtin, or file
alias check-clones='catless ~/.local/share/logs/repo-update.log'	# read update log for cloned repositories
alias check-nala='if command -v nala >/dev/null; then sudo nala update && nala list --upgradeable;else echo "Nala not installed";fi'	# check for updates with Nala
alias clean-c="find . -maxdepth 1 -type f \( -name "a.out" -o -iname "*.o" -o -iname "*~" \) -print -exec rm -v {} \;"
alias cleancat="grep -Ev '^(#|$)'"	# display a file, ignoring commented and blank lines
alias cleantmp='/usr/bin/find /tmp -type f \( ! -user root \) -atime +2 -delete 2>/dev/null'	# non-root temp files > 2 days
alias clr="printf '\e[H\e[2J\e[3J'"	# clears screen without scrollback
alias cls='history -w && history -c && clear'	# Clear bash history and clear screen
alias copy='cp -iv'	# interactive & verbose copy
alias cpu5="ps auxf | sort -nr -k 3 | head -5"	# top 5 CPU processes
alias dc="date +'%A %d %B %Y %R' && cal -3"	# date with 3-month calendar
alias deb-keyring='gpg --recv-key --keyserver keyring.debian.org 6294BE9B'
alias deb-verify256='gpg --verify SHA256SUMS.sign SHA256SUMS'
alias deb-verify512='gpg --verify SHA512SUMS.sign SHA512SUMS'
alias devglow='glow ~/.local/share/doc/devnotes.md'	# View developer notes
alias devnotes="$EDITOR $HOME/.local/share/doc/devnotes.md"	# Edit developer notes
alias df='df -h -x tmpfs -x fuse.portal' # ignore tmpfs and fuse.portal
alias dirs="dirs -v"
alias dos2linux-c="find . -maxdepth 1 -type f \( -name "*.c*" -or -name "*.h" \) -exec sed -i.bak 's/\r//g' '{}' \;"
alias dsh-all='dsh -aM -c'	# send command to all systems using DSH
alias du='du -h'
alias fcd='cd "./$(fzf < <(find -maxdepth 1 -type d))"'	# use fzf to cd to a directory
alias ff='clear;fastfetch;shuf -n 1 ~/.local/share/doc/leave.txt'
alias findwifi="sed '/SSID/d;/^--/d' < <(nmcli -f SSID,SECURITY,SIGNAL,BARS dev wifi)"	# Dectect Wi-Fi networks
alias fixjpeg="find ~/Pictures -type f -name "*.jpeg" -exec rename -v 's/.jpeg$/.jpg/i' {} \;"	# change .jpeg to .jpg in Pictures directory
alias freshclam='sudo freshclam'	# update clamAV signatures
alias freshenup='~/bin/iru-fresh-editor -u'	# update Fresh Editor
alias free='free -h'	# Memory status
alias fu='~/bin/iru-fastfetch -u'	# update Fastfetch
alias getclip="xclip -selection clipboard -o"	# paste clipboard to terminal
alias glow='glow -p'
alias go-finance='cd ~/Documents/Finance/CY2026/;ls -lhF --time-style=long-iso'
# alias grep='grep --color=auto'
# alias fgrep='fgrep --color=auto'
# alias egrep='egrep --color=auto'
alias install="sudo apt install"	# install package
alias icat="kitten icat"	# display an image in the terminal
alias ip='ip -color'	# show color in ip results
alias jdate="date +'%A, %d %b %Y (%y%j)'"	# show current and Juiian date
alias k9='kill -9'
alias killall='killall -v'
alias kssh="kitty +kitten ssh"	# use kitty features when connecting to remote server with ssh
alias list-tar="tar tvf"	# list contents of a tar archive
alias list-zip="unzip -l"	# list contents of a zip archive
alias lsmount="column -t < <(mount)"	# show mounted file systems in column format
alias m='micro'	# launch micro
alias mcalias="$EDITOR $HOME/.bash_aliases && source $HOME/.bash_aliases"	# Edit .bash_aliases & source on exit
alias mcbash="$EDITOR $HOME/.bashrc && source $HOME/.bashrc"	# Edit .bashrc and source on exit
alias mem5="ps auxf | sort -nr -k 4 | head -5"	# top 5 processes in memory
alias motd='shuf -n 1 ~/.local/share/doc/leave.txt'	# display a random line from leave.txt file
alias move='mv -iv'	# interactive, verbose move
alias mu='iru-micro -u'	# update micro
alias myip=" awk '{print $1}' < <(hostname -I); curl -s ifconfig.me && echo ' '"	# display local & public IP addresses
alias nanoalias="nano $HOME/.bash_aliases && source $HOME/.bash_aliases"	# Edit .bash_aliases with nano and source on exit
alias path='sed "s,:,\n,g" <<< $PATH'	# show current exectuble paths
alias PH-time='TZ="Asia/Manila" date +"%F %R"'	# date and time in the Philippines
alias ps='ps auxf'
alias rbt='sudo systemctl reboot'
alias restore-bg='~/.config/i3/backgrounds.sh'
alias sba='source ~/.bash_aliases'
alias sbrc='source ~/.bashrc'
alias scg='shellcheck -f gcc'	# Run Shellcheck using gcc format
alias shellcheck='shellcheck --color=always'	# Run Shellcheck ignoring SC1091 error when sourcing functionlib
alias sdn='sudo systemctl poweroff'
alias setclip="xclip -o -selection clipboard"	# Copy to clipboard
alias speedtest="curl -s https://raw.githubusercontent.com/PeterLinuxOSS/speedtest-cli/master/speedtest.py | python -"
alias tb='nc termbin.com 9999'	# Share a file on Termbin
alias termsize='echo "Rows=$(tput lines) Cols=$(tput cols)"'	# show size of terminal
alias todo10="scp $HOME/.local/share/doc/todo.lst rick@192.168.0.10:.local/share/doc/"	# Send todo list to main system
alias top='btop || htop || top'
alias txt2pdf='libreoffice --convert-to pdf'	# convert a LibreOffice .odt file to PDF
alias upgrade="sudo apt update && sudo apt dist-upgrade"	# update apt cache and install updates
alias webcamcheck="grep -iw webcam < <(/usr/bin/lsusb) || echo 'No webcam found.'"	# Checks for USB webcam
alias wifipass="sudo grep -r '^psk=' /etc/NetworkManager/system-connections/ | cut -d'/' -f5 | sed 's/.nmconnection:psk=/ = /'"	# show WiFi passwords
alias yt='yt-dlp --add-metadata -ic'		# download video
alias yta='yt-dlp --add-metadata -xic'	# download audio

# alias chmod commands
alias mx='chmod a+x'
alias 000='chmod -R 000'	# no permissions
alias 440='chmod -R 440'	# r--r-----	/etc/sudoers.d/
alias 600='chmod -R 600'	# rw------- ~/.ssh/
alias 644='chmod -R 644'	# rw-r--r--
alias 664='chmod -R 664'	# rw-rw-r--
alias 666='chmod -R 666'	# rw-rw-rw-
alias 755='chmod -R 755'	# rwxr-xr-x
alias 777='chmod -R 777'	# rwxrwxrwx

# file aliases
alias ..='cd ..'	# back 1 directory
alias ...='cd ../..'	# back 2 directories
alias ....='cd ../../..'	# back 3 directories
# alias l='ls -CF'	# columns and append */=>@|
# alias la='la -AF'	# all but without implied . and ..
# alias ll='ls -alF'	# all, long listing, append */=>@|
# alias ls='ls --color=auto --group-directories-first'
alias lsl='ls -lhF --time-style=long-iso'	# long listing, human readable
alias lsal='ls -AlhF --time-style=long-iso'	#all, long listing, human readable
alias lsr='ls -RF'	# list recursively
alias lst='ls -trF'	# list by time, oldest first
alias lslt='ls -lhtrF --time-style=long-iso'	# list by time, oldest first
alias lf="grep -Ev '^d' <(ls -l)"  # files only (not hidden)
alias ldir="grep -E '^d' <(ls -l)"   # directories only (not hidden)
alias mkdir="mkdir -p"	# create parent if it does not exist
alias mkd='mkdir -pv'	# create parent if it does not exist with verbose
alias tree="tree -CAhF -I '.git' --charset X --dirsfirst"	# list directories first
alias treea="tree -CAahF -I '.git' --charset X --dirsfirst"	# list all files
alias treed="tree -CAFd -I '.git' --charset X"	# directories only tree

# git aliases
alias batdiff='bat --diff'
alias chlog="sed '/CHANGELOG.md/d' <(git log --pretty="-%s") > CHANGELOG.md"
alias gc="git clone"	# clone a git repository
alias gdiff='git diff'	# show the difference with committed file
alias gcop='git checkout .;git pull'	# restore unstaged files then pull from repo
alias gs='git status'
alias gss='git status --short'	# short status
alias gl='git log --oneline --graph --decorate'	# log 1 commit per line
alias glog='git log --graph --abbrev-commit --decorate --date=relative --all'
alias gln='git log -n --graph --abbrev-commit --decorate --date=relative --all -n'	# last n commits
alias gp='git push'
alias gpl='git pull'
alias gpush='git push'
alias grestore='git restore'
alias gunstage='git restore --staged'

# ping aliases
alias ping='ping -c 10'					# standard ping
alias p8='ping -4 -c 8 8.8.8.8'			# ping Google DNS server
alias pho='ping -4 -c 8 127.0.0.1'		# ping home
alias pig='ping -4 -c 8 google.com'		# ping Google DNS server
alias pro='ping -4 -c 8 192.168.0.1'	# ping local gateway

# sudo aliases
alias fuck='sudo'
alias please='sudo'
alias shit='sudo'
alias suod='sudo'

# trash aliases (requires trash-cli)
alias trash='/usr/bin/trash-put'
alias list-trash='/usr/bin/trash-list'
alias empty-trash='/usr/bin/trash-empty'
alias rm-trash='/usr/bin/trash-rm'
restore-trash() { /usr/bin/trash-restore $1; }

# Alias Functions

# Check if a package exists in user's path
exist() {
  command -v "$1" &>/dev/null && echo "$1 installed" || echo "$1 not installed"
}

inrepos() {
	pkg=$(awk '/Package:/ {print $NF}' < <(apt-cache show "$1" 2>/dev/null))
	[[ "$pkg" ]] && echo "$1 found in repos" || echo "$1 not found in repos"
}

# return N days in the future
future() {
  echo "$1 days from now will be $(date -d "$(date +%y-%m-%d) + $1 days" +"%d %b %Y")"
}

# Kill background jobs
killjobs() {
  kill -9 $(jobs -ps)
}

# Remove backup files ending with ~ (tilde)
rm~() {
  find ./ -maxdepth 1 -type f -regex '\./.*~$' -print -exec rm {} \;
}

# Show a directory listing when using 'cd'
cdls() {
  local dir="${1:-$HOME}"
  if [[ -d "$dir" ]]; then
    builtin cd "$dir" >/dev/null; /bin/ls -ACF --group-directories-first --color=auto
  else
    printf "bash: cdls: $dir: Directory not found\n"
  fi
}

# Show a long directory listing when using 'cd'
cdlh() {
	local dir="$*"
	[[ "$#" -eq 0 ]] && dir="${HOME}"
	if [[ -d "$dir" ]]; then
		builtin cd "${dir}" && /bin/ls -lhAF --time-style=long-iso --group-directories-first --color=auto --ignore=lost+found
	else
    printf "bash: cdls: $dir: Directory not found\n"
	fi
}

# Goes up a specified number of directories  (i.e. up 4)
cdup() {
	local d=""
	limit="$1"
	for ((i = 1; i <= limit; i++)); do
		d="$d/.."
	done
	d=$(sed 's/^\///' <<< "$d")
	if [[ -z "$d" ]]; then
		d=..
	fi
	cd "$d"
}

# copy with a progress bar
cpp() {
	set -e
	strace -q -ewrite cp -- "${1}" "${2}" 2>&1 |
		awk '{
	count += $NF
	if (count % 10 == 0) {
		percent = count / total_size * 100
		printf "%3d%% [", percent
		for (i=0;i<=percent;i++)
			printf "="
			printf ">"
			for (i=percent;i<100;i++)
				printf " "
				printf "]\r"
			}
		}
	END { print "" }' total_size="$(stat -c '%s' "${1}")" count=0
}

# Copy a file to a directory and cd to that directory
cpcd() {
  if [[ -d "$2" ]]; then
    cp $1 $2 && cd $2
  else
    cp $1 $2
  fi
}

# Move a file to a directory and cd to that directory
mvcd() {
  if [[ -d "$2" ]]; then
    mv $1 $2 && cd $2
  else
    mv $1 $2
  fi
}

# Create a directory and cd to it
mkcd() {
  mkdir -p "$1"
  cd "$1"
}

# Copy a text file to remote hosts using DSH
# $1 = filename $2 = dsh group $3 = target directory on remote host
dcp() {
	dsh -g "$2" -i -c "tee $3/${1##*/}" <<< "$1"
}

# Execute a command to remote hosts using DSH
# $1 = dsh group name, $2 = command (in quotes)
dsh-grp() {
	dsh -M -g $1 -c $2
}

# Execute a command to a remote server via SSH
# $1 = last octet of IP, $2= 'command' (scripts should be prefessed by bin/)
ssh-cmd() {
	ssh 192.168.0."$1" "$2"
}

# Decrypt an encrypted PDF file
decryptpdf() {
	qpdf --password="$1" --decrypt "$2".pdf --replace-input
}

# Stage a file and commit, using pre-commit hook
gcommit() {
	git status --short
	git add $1
	git commit -m "$1: $2" # && git push
}

# Stage all modified files, and commit using pre-commit hook
gcommitall() {
	git status --short
	git add -A
	git commit -m "$1" # && git push
}

# Stage a file and commit, without using pre-commit hook
ncommit() {
	git status --short
	git add $1
	git commit -m "$1: $2" --no-verify # && git push
}

# Stage all modified files, and commit without using pre-commit hook
ncommitall() {
	git status --short
	git add -A
	git commit -m "$1" --no-verify # && git push
}

# Pipe git diff into bat
# batdiff() {
#     git diff --name-only --relative --diff-filter=d | xargs bat --diff
# }

# Extract compressed files
ex() {
  if [[ -f "$1" ]]; then
    case "$1" in
      *.tar.bz )    tar xjf "$1"  ;;
      *.tar.gz )    tar xzf "$1"  ;;
      *.bz2 )       bunzip2 "$1"  ;;
      *.rar )       unrar  "$1"   ;;
      *.gz )        gunzip "$1"   ;;
      *.tar )       tar xf "$1"   ;;
      *.tbz2 )      tar xjf "$1"  ;;
      *.tgz )       tar xzf "$1"  ;;
      *.zip )       unzip "$1"    ;;
      *.Z )         uncompress "$1" ;;
      *.7z )        7z x "$1"     ;;
      *.deb )       ar x "$1"     ;;
      *.tar.xz )    tar xf "$1"   ;;
      *.tar.zst )   unzstd "$1"  ;;
      * )           echo "$1 cannot be extracted via ex function"
    esac
  else
    echo "$1 is not a valid file."
  fi
}

# bat help wrapper (requires bat)
alias bathelp='bat --plain --language=help'
Help() {
	bathelp < <("$@" --help 2>&1)
}

cheat() {
	bat -p < <(curl -s cheat.sh/$1)
}

tsl() {
	if dpkg -l timeshift &>/dev/null; then awk 'NR!=1 && NR!=3' < <(sudo timeshift --list); else echo "Timeshift not installed."; fi
}

preview-file() {
	file=$(find . -type f | sort -d | fzf --reverse --preview="bat --style=full --color=always --line-range=:500 {}" --bind shift-up:preview-page-up,shift-down:preview-page-down --border=rounded)
	[[ "$file" ]] && ${EDITOR} "$file"
}

field() {
	awk -F "${2:- }" "{print \$${1:-1} }"
}

dpush() {
	local re="^[0-9]+$"
	if [[ $1 =~ $re ]]; then
		pushd +"$1"
	elif [[ -d $1 ]]; then
		pushd $1
	elif [[ $# -eq 0 ]]; then
		pushd
	else
		printf "%s not found\n" "$1" >&2
	fi
}

dpop() {
	local re="^[0-9]+$"
	if [[ $1 =~ $re ]]; then
		popd +"$1"
	elif [[ $# -eq 0 ]]; then
		popd +0
	else
		echo "Invalid input." >&2
	fi
}

# Send shellcheck results to a hidden log file
sc() {
	tee ./.shellcheck.log < <(shellcheck -f gcc "$1")
	[[ -s ./.shellcheck.log ]] || tee -a ./.shellcheck.log <<< "$1: No shellcheck issues found."
}

# Create a bash script on the fly
qscript() {
	cat <<- 'EOF' > $1
	#!/usr/bin/env bash
	# shellcheck source=/home/rick/bin/files/functionlib.bash
	. ~/bin/files/functionlib.bash || { printf "\e[91mERROR:\e[0m Unable to source functionlib.bash\n"; exit 1; }
	EOF
	chmod 755 $1
	$EDITOR $1
}

# Convert Juian date to YY-MM-DD
j2cal() {
	day="$1"
	date -d "`date +%Y`-01-01 +$(( ${day} - 1 ))days" +%Y-%m-%d
}

# Convert epoch date to human readable (print current date if no args)
epoch() {
	local num=${1:--1}
	printf '%(%B %d, %Y %-I:%M:%S %p %Z)T\n' "$num"
}
