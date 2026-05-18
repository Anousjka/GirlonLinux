function fish_prompt
    echo -n "❯ "
end

function fish_greeting
    set_color cyan

    # Tijd
    set time (date "+%H:%M:%S")

    # Hostname
    set host (hostname)

    # Uptime
    set uptime (uptime -p)

    # User
    set user (whoami)

    # Distro (via /etc/os-release)
    set distro (grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

    # Kernel
    set kernel (uname -r)

    echo "╭──────────────────────────────────╮"
    echo "   👋 Welcome back $user"
    echo "╰──────────────────────────────────╯"

    set_color normal
end

if status is-interactive
    fastfetch
end
# set --erase fish_greeting
# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
