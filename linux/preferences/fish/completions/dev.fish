complete -c dev -f -n __fish_use_subcommand -a 'help check unit test verify cov watch files git disk clean power boost rust aws cloud docker zed js python debug'
complete -c dev -f -n '__fish_seen_subcommand_from help' -l list -d 'Print matching commands'
complete -c dev -f -n '__fish_seen_subcommand_from clean check unit test verify cov' -a '(cargo metadata --offline --no-deps --format-version 1 2>/dev/null | jq -r ".packages[].name")'
