# Sign commits with SSH

Choose a signing identity you already control. Keep the handle outside the checkout.
Put only the first two fields of the OpenSSH public key in `signing.pub` beside your private
host module. Check its fingerprint against the original. Public keys and email addresses
identify you. Home Manager writes both to the Nix store.

In your host module, bind the following function to `home-manager.users.<name>`. It uses
`dotfiles` from the enclosing host module.

```nix
{ config, lib, ... }:
{
  imports = [ dotfiles.homeModules.ssh-signing ];
  programs.git.settings.user = {
    name = "Example Developer";
    email = "developer@example.com";
  };
  dotfiles.signing = {
    handle = "${config.home.homeDirectory}/.ssh/signing";
    publicKey = lib.fileContents ./signing.pub;
  };
}
```

For a Secure Enclave handle, add `provider = "/usr/lib/ssh-keychain.dylib";` to the signing
block. The signer uses Apple's `ssh-keygen` for this key. Choose biometric protection when
provisioning a hardware identity if you want to confirm each use. The module creates no keys
and leaves SSH authentication alone.

Git signs commits and tags by default. After your next signed commit run `git verify-commit HEAD`.
The trust file covers this principal and key for Git signatures. To retain old verification
keys during rotation, supply `programs.git.signing.allowedSigners` with the full set of trusted
records. Register your public signing key separately with your Git host.
