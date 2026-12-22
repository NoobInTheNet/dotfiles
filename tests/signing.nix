# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  host = self.darwinConfigurations.example.extendModules {
    modules = [
      {
        home-manager.users.example = {
          imports = [
            self.homeModules.ssh-signing
            ../hosts/signing.nix
          ];
          dotfiles.signing.provider = "/usr/lib/ssh-keychain.dylib";
        };
      }
    ];
  };
  user = host.config.home-manager.users.example;
in
pkgs.runCommandLocal "signing"
  {
    nativeBuildInputs = [
      pkgs.gitMinimal
      pkgs.openssh
    ];
  }
  ''
    cd ${user.home.activationPackage}/home-files/.config/git
    test "$(git config -f config gpg.format)" = ssh
    test "$(git config -f config commit.gpgsign)" = true
    test "$(git config -f config user.signingkey)" = ${pkgs.lib.escapeShellArg user.dotfiles.signing.handle}
    test "$(git config -f config gpg.ssh.allowedSignersFile)" = "${user.xdg.configHome}/git/allowed_signers"
    signer=$(git config -f config gpg.ssh.program)
    test -x "$signer"
    grep -Fq 'SSH_SK_PROVIDER=/usr/lib/ssh-keychain.dylib' "$signer"
    grep -Fq 'developer@example.com namespaces="git" ' allowed_signers
    cut -d' ' -f3- allowed_signers | ssh-keygen -lf - >/dev/null
    touch "$out"
  ''
