function gh --description 'Select GitHub CLI configuration by working directory'
    set -l config_dir "$HOME/.config/gh"
    if string match --quiet -- "$HOME/ghq/github.com/jubilee-works/*" "$PWD/"
        set config_dir "$HOME/.config/gh-company"
    end

    # Environment tokens override configuration, so exclude them for this call.
    command env -u GH_TOKEN -u GITHUB_TOKEN GH_CONFIG_DIR="$config_dir" gh $argv
end
