function rfind --description 'Find code with ripgrep and open the selected line in Zed'
    if not set -q argv[1]
        echo 'Usage: rfind PATTERN [PATH]' >&2
        return 2
    end
    set -l hit (rg --line-number --no-heading --color=never --smart-case -- "$argv[1]" $argv[2..-1] |
        fzf --delimiter=: --preview 'bat --color=always --highlight-line {2} -- {1}' --preview-window '+{2}-/2' |
        string split -m 2 :)
    if test (count $hit) -ge 2
        zed "$hit[1]:$hit[2]"
    end
end
