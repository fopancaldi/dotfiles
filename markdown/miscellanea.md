# Useful commands

### Show all users

    getent passwd # Equivalent to 'cat /etc/passwd'

### Show all groups

    getent group # Equivalent to 'cat /etc/group'

### List all groups the user belongs

    groups

### Remove a user from a group

    gpasswd -d <user> <group>

### Erase root password and disable root login

BE SURE TO HAVE AN ACCOUNT WITH SUPERUSER PRIVILEGES (and run this command from that account)

    sudo passwd -dl root

### Find which package should be installed to access a command

    apt-file search <file> # Debian
    dnf provides <file> # Fedora
    pacman -F <file> # Arch
    (TODO) packages.command-not-found.enable = true # NixOS, in configuration.nix

Note that `apt-file` must be installed, via `sudo apt install apt-file`.

### List all explicitly installed packages

    apt list --installed | grep '\[installed\]' # Debian
    TODO # Fedora
    pacman -Qte # Arch

On NixOS, they are in `configuration.nix` (or in a file imported in it).

### Download music via yt-dlp

    yt-dlp <youtube_link> --extract-audio --audio-format <format> --audio-quality <quality> [--no-playlist]

where `<format>` is suggested to be either `flac` or `mp3` and `quality` is between 0 and 10 included (the lower, the better the quality).

### TODO

    ffmpeg -i song.mp3 -i image.png -metadata title="" -metadata artist="" -metadata album="" -c copy -map 0 -map 1 result.mp3

### Serve a directory as a web server

    python -m http.server <port-number>

where `<port-number>` is the port which should host the server.

### From inside a virtual machine, mount a host directory exposed via virtiofs

    sudo mount -t virtiofs <mount_tag_from_host> <guest_directory>
