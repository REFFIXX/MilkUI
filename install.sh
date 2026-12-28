#!/bin/sh
# LinkUI on your own OpenWrt:
#   sh -c "$(wget -qO- https://raw.githubusercontent.com/REFFIXX/LinkUI/apk/install.sh)"
# It looks at the router first, asks one question, and installs one package with OpenWrt's own
# package manager. LuCI stays on the router. To remove it: apk del milkui
# Without questions: add  sh replace  or  sh beside  at the end.
SOURCE='https://raw.githubusercontent.com/REFFIXX/LinkUI/apk'
NEED=3008

say() { printf '%s\n' "$*"; }
stop() {
	printf '\nLinkUI is not installed: %s\n' "$1" >&2
	[ -z "$2" ] || printf '%s\n' "$2" >&2
	exit 1
}

main() {
	choice=$1
	case $choice in '' | replace | beside) ;; *) stop "\"$choice\" is not a choice." 'Use replace or beside.' ;; esac

	# 1. does it fit this router?
	[ -r /etc/openwrt_release ] || stop 'this is not OpenWrt.'
	. /etc/openwrt_release
	[ "$(id -u)" = 0 ] || stop 'log in as root first.'
	case $DISTRIB_ID in Milk* | LinkWRT*) stop "this router has $DISTRIB_ID, and that has it already." ;; esac
	case $DISTRIB_RELEASE in
		SNAPSHOT*) ;;
		[0-9]*.[0-9]*)
			major=${DISTRIB_RELEASE%%.*} minor=${DISTRIB_RELEASE#*.}
			minor=${minor%%[!0-9]*}
			[ "$major" -gt 25 ] || { [ "$major" = 25 ] && [ "${minor#0}" -ge 12 ]; } ||
				stop "this router has OpenWrt $DISTRIB_RELEASE." 'LinkUI needs OpenWrt 25.12 or newer: https://openwrt.org/toh/start' ;;
		*) stop "OpenWrt \"$DISTRIB_RELEASE\" is not known here." ;;
	esac
	command -v apk >/dev/null || stop 'this OpenWrt has no apk.' 'LinkUI needs OpenWrt 25.12 or newer.'
	if command -v swconfig >/dev/null && [ -n "$(swconfig list 2>/dev/null)" ]; then
		stop 'the switch of this router uses the old swconfig driver.' 'LinkUI works with routers that use DSA.'
	fi
	memory=$(($(sed -n 's/^MemTotal: *\([0-9]*\).*/\1/p' /proc/meminfo) / 1024))
	[ "$memory" -ge 100 ] || stop "the router has $memory MB of memory." 'It needs 128 MB.'
	room=$(df -k /etc | awk 'END { print $(NF-2) }')
	[ -e /usr/share/milkui/addon ] || [ "$room" -ge "$NEED" ] || stop "there is $((room / 1024)) MB free on the router, and it needs $((NEED / 1024)) MB."
	model=$(cat /tmp/sysinfo/model 2>/dev/null)
	say '' "LinkUI on ${model:-this router}, OpenWrt $DISTRIB_RELEASE" ''

	# 2. the one question
	now=$(uci -q get milkui.luci.start)
	if [ -z "$choice" ] && [ -n "$now" ]; then
		[ "$now" = luci ] && choice=beside || choice=replace
	elif [ -z "$choice" ]; then
		say 'How do you want it?' '' \
			'  1  Replace LuCI (suggested). The address of the router opens LinkUI.' \
			'     LuCI stays on the router, and opens again under LuCI Access.' \
			'  2  Next to LuCI. All stays as it is, and LinkUI is at /milkui/.' ''
		# the script itself can be the input (wget | sh), so the answer is read from the terminal
		( : </dev/tty ) 2>/dev/null || stop 'nobody can answer the question here.' "Add your choice at the end: sh replace  or  sh beside"
		while :; do
			printf 'Your choice [1]: '
			read -r answer </dev/tty || exit 1
			case $answer in '' | 1) choice=replace; break ;; 2) choice=beside; break ;; esac
			say 'Type 1 or 2.'
		done
		say ''
	fi

	# 3. the source with its key, and the package
	key=/etc/apk/keys/milkui.pem list=/etc/apk/repositories.d/milkui.list
	new=
	[ -e "$list" ] || new=1
	give_up() {
		[ -z "$new" ] || rm -f "$key" "$list"
		stop "$1" "$2"
	}
	trap 'give_up "it was stopped."' INT TERM
	mkdir -p /etc/apk/keys /etc/apk/repositories.d
	cat >"$key" <<-'KEY'
	-----BEGIN PUBLIC KEY-----
	MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAExkniqsN2LNMEqnKMFNrS94/7sLNs
	E4uSd9bGWZtfQYLJNlHC0DMSz/8CXVbI9M8DryU5qRk4Fi/Y41LOCPFczQ==
	-----END PUBLIC KEY-----
	KEY
	say "$SOURCE/packages.adb" >"$list"
	say 'Getting the list of packages...'
	log=/tmp/milkui-install.log
	apk --wait 120 update >"$log" 2>&1
	apk search -e milkui 2>/dev/null | grep -q . ||
		give_up 'its source does not answer.' "Is the router online, and is its clock right? It says: $(date). More in $log"
	say 'Installing...'
	# from here on it finishes, also when the window of the terminal is closed
	# Not TERM: with it a lock of OpenWrt can't be given back, and the install waits for ever.
	trap '' HUP INT PIPE
	trap - TERM
	# what is there already stays as it is: only packages that are missing come with it
	# another program can use the package manager just now, as after a start
	apk --wait 120 add milkui >"$log" 2>&1 || { cat "$log" >&2; give_up 'the package manager said no (see above). Nothing of your settings has changed.'; }
	[ -z "$now" ] || apk --wait 120 upgrade milkui >>"$log" 2>&1
	rm -f "$log"

	# 4. the start page
	[ "$choice" = beside ] && start=luci || start=milkui
	uci set milkui.luci.start=$start
	uci commit milkui
	/usr/libexec/milkui/start-page apply
	/etc/init.d/uhttpd restart >/dev/null 2>&1
	address=$(uci -q get network.lan.ipaddr)
	address=${address%% *}
	address=${address%%/*}
	where=/
	[ "$choice" = replace ] || where=/milkui/
	say '' "Done. Open http://${address:-the address of the router}$where and log in with the password of the router."
	[ "$choice" = beside ] || uci -q get uhttpd.main.ucode_prefix | grep -q luci-closed ||
		say 'LuCI stays open too, at /cgi-bin/luci/: the web server of this OpenWrt is too old to close it. The newest OpenWrt can.'
	grep -q '^root:[^:*!x]' /etc/shadow 2>/dev/null || say 'The router has no password yet. LinkUI helps you to set one.'
	say 'To remove it: apk del milkui' ''
}

# the last line, so that half a download does nothing
main "$1"
