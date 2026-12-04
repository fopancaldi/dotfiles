$env.EDITOR = 'nvim'
$env.MANPAGER = 'nvim +Man!'
$env.PATH ++= ['~/.local/bin' '~/.cargo/bin' '~/.ghcup/bin' '~/matlab/bin']
$env.config.history.path = $"($nu.home-dir)/.local/state/nushell"

$env.CARAPACE_BRIDGES = 'bash'
mkdir $"($nu.cache-dir)"
carapace _carapace nushell | save --force $"($nu.cache-dir)/carapace.nu"
