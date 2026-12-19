# How the profiles fit together

The [flake](../../flake.nix) gives the example two modules. The first sets shared defaults and
imports Home Manager. The second describes one [host](../../hosts/example.nix). The core has
no account to manage until the host supplies one.

The short name selects a system user and a Home Manager profile. Home Manager gets the home
directory from that user and uses the system package set. Changing one input revision can
therefore affect both profiles. Building the entire system checks that the two still fit together.

A downstream flake can replace the host while importing the same core. Its own lock file controls
when it adopts changes. This keeps private settings out of the public dependency graph and lets
the example build independently.

The [showcase](../../hosts/showcase.nix) extends the example. Its imports double as the
integration test, so the checks build exactly the composition readers see. Optional packages,
the external skill and the Linux guest stay out of the small system.

The Home Manager modules take their settings from the user profile. A standalone profile can
therefore import Git or Zed without importing nix-darwin. The host supplies the author's
identity and decides whether to sign. Only the local services require macOS.
