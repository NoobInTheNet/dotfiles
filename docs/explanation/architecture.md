# How the profiles fit together

The [flake](../../flake.nix) gives nix-darwin two modules. The first sets shared defaults and
imports Home Manager. The second describes one [host](../../hosts/example.nix). The core has
no account to manage until the host supplies one.

The short name selects a system user and a Home Manager profile. Home Manager gets the home
directory from that user and uses the system package set. Changing one input revision can
therefore affect both profiles. Building the entire system checks that the two still fit together.

A downstream flake can replace the host while importing the same core. Its own lock file controls
when it adopts changes. This keeps private settings out of the public dependency graph and lets
the example build independently.

The Home Manager modules take their settings from the user profile. None needs the system
configuration. A standalone profile can therefore import just Git or the full set without
importing nix-darwin. The host supplies the author's identity and decides whether to sign.
