$env.EDITOR = 'nvim'
$env.MANPAGER = 'nvim +Man!'
for dir in ['.local' '.cargo' '.ghcup' 'matlab'] {
  $env.PATH | append ($nu.home-dir | path join $dir | path join 'bin')
} 
$env.config.history.path = $nu.data-dir

$env.CARAPACE_BRIDGES = 'bash'
mkdir $"($nu.cache-dir)"
carapace _carapace nushell | save --force $"($nu.cache-dir)/carapace.nu"
