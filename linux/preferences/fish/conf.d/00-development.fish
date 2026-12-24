fish_add_path --global ~/.local/bin ~/.cargo/bin
status is-interactive; or return
# Avoid installing competing bindings over an existing custom guide.
if functions -q __dev_guide_prompt; or test -f ~/.config/fish/conf.d/guide.fish
    return
end
set -g fish_greeting
set -gx BAT_THEME TwoDark
set -gx FZF_DEFAULT_OPTS '--height=65% --layout=reverse --border=rounded --info=inline --color=hl:#56a8f5,hl+:#6aab73,pointer:#cf8e6d'
set -gx FZF_CTRL_T_COMMAND 'fd --type f --exclude .git --exclude target --exclude node_modules --exclude .venv'
set -gx FZF_CTRL_T_OPTS "--preview 'bat --style=numbers --color=always --line-range=:250 -- {}'"
set -gx FZF_ALT_C_COMMAND 'fd --type d --exclude target --exclude node_modules --exclude .venv'
if type -q delta; and not set -q GIT_PAGER
    set -gx GIT_PAGER 'delta --paging=auto --navigate'
end
if type -q fzf
    fzf --fish | source
end
if type -q zoxide
    zoxide init fish | source
end
if type -q atuin; and not set -q fish_private_mode
    atuin init fish --disable-up-arrow --disable-ctrl-r | source
    bind alt-r _atuin_search
end
function __portable_guide
    dev help (commandline -b | string collect)
    commandline -f repaint
end
bind alt-h __portable_guide
bind -M insert alt-h __portable_guide

for spec in 'gs git status --short --branch' 'gd git diff' 'gl git log --oneline --graph --decorate' 'lg lazygit' 'dc docker compose' 'c cargo' 'cc cargo check' 'ct cargo nextest run' 'cf cargo fmt' 'cl cargo clippy --all-targets' 'cb cargo build' 'ccp cargo check -p' 'ctp cargo nextest run -p' 'dpf dprint fmt' 'rf ruff format' 'rc ruff check' 'venv uv venv' 'av source .venv/bin/activate.fish' 'nd npm run dev' 'nt npm test' 'nb npm run build'
    set -l pair (string split -m1 ' ' -- "$spec")
    abbr --query "$pair[1]"; or abbr -a -- "$pair[1]" "$pair[2]"
end
