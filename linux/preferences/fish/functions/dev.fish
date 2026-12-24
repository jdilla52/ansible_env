function dev --description 'Portable development shortcuts and searchable command guide'
    set -l action "$argv[1]"
    switch "$action"
        case check unit test watch cov verify
            set -l package
            if set -q argv[2]
                set package -p "$argv[2]"
            end
            switch "$action"
                case check
                    cargo check $package $argv[3..-1]
                case unit
                    cargo test --lib $package $argv[3..-1]
                case test
                    cargo nextest run $package $argv[3..-1]
                case watch
                    bacon clippy
                case cov
                    cargo llvm-cov nextest $package --html --open
                case verify
                    cargo fmt $package --check; and cargo clippy $package --all-targets -- -D warnings; and cargo nextest run $package
            end
            return $status
        case files
            yazi
            return $status
        case git
            lazygit
            return $status
        case clean
            if test (count $argv) -ne 2
                echo 'Usage: dev clean PACKAGE (preview only)' >&2
                return 2
            end
            cargo clean --offline --dry-run -p "$argv[2]"
            return $status
        case power
            powerprofilesctl get
            return $status
        case boost
            if not contains -- "$argv[2]" check unit test verify cov
                echo 'Usage: dev boost check|unit|test|verify|cov [package]' >&2
                return 2
            end
            if not grep -qsx 1 /sys/class/power_supply/*/online 2>/dev/null
                echo 'Connect external power before starting a performance run.' >&2
                return 1
            end
            powerprofilesctl launch --profile performance --reason 'Rust build' -- fish -c 'dev $argv' $argv[2..-1]
            return $status
        case disk
            df -h .
            for dir in target ~/.cargo/registry ~/.cache/uv ~/.npm
                test -d "$dir"; and du -sh -- "$dir"
            end
            return 0
        case help
            set -e argv[1]
    end
    set -l guide ~/.config/fish/tools.txt
    set -l list 0
    if test "$argv[1]" = --list
        set list 1
        set -e argv[1]
    end
    set -l query (string join ' ' -- $argv)
    set -l options
    switch (string lower -- "$query")
        case aws git rust js python zed debug cloud docker history
            set options --exact --no-sort
    end
    if not type -q fzf
        grep -iF -- "$query" "$guide"
        return
    end
    if test $list = 1; or not isatty stdout
        fzf $options --filter="$query" < "$guide"
        return
    end
    set -l choice (fzf $options --no-multi --query="$query" --prompt='Guide › ' --header='Enter fills the prompt for review. Esc cancels. Keys show help.' < "$guide" | string split '|')
    test (count $choice) -eq 3; or return 0
    if test "$choice[1]" != Keys; and commandline -r -- "$choice[2]" 2>/dev/null
        commandline -C (string length -- "$choice[2]")
    else
        printf '\n%s  %s\n' "$choice[2]" "$choice[3]"
    end
end
