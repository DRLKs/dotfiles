#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1="\[\e[32m\]\u \w \[\e[36m\]❯\[\e[0m\] "


# Make SDK commands available without running SDK scripts at startup.
if [[ -d "$HOME/google-cloud-sdk/bin" ]]; then
    case ":$PATH:" in
        *":$HOME/google-cloud-sdk/bin:"*) ;;
        *) export PATH="$HOME/google-cloud-sdk/bin:$PATH" ;;
    esac
fi

if [[ -r "$HOME/google-cloud-sdk/completion.bash.inc" ]]; then
    _load_gcloud_completion() {
        complete -r gcloud
        source "$HOME/google-cloud-sdk/completion.bash.inc" || return 1
        return 124  # Ask Bash to retry with the SDK's completion function.
    }
    complete -F _load_gcloud_completion gcloud
fi

# opencode
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Load Conda in this shell on first use so activation persists.
if [[ -r /opt/miniconda3/etc/profile.d/conda.sh ]]; then
    conda() {
        unset -f conda
        source /opt/miniconda3/etc/profile.d/conda.sh || return
        conda "$@"
    }
fi

# yazi: "y" opens yazi and cd's into the last directory on exit
y() {
    local tmp cwd
    tmp="$(mktemp -t yazi-cwd.XXXXXX)"
    yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

# Private and machine-specific settings
if [[ -f "$HOME/.bashrc.local" ]]; then
    source "$HOME/.bashrc.local"
fi
