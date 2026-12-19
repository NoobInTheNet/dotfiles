{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    mkDefault
    mkIf
    mkOption
    types
    ;
  cfg = config.dotfiles.signing;
  email = config.programs.git.settings.user.email or "";
  # Git invokes this program for both signing and verification. Keep provider selection local.
  signer = pkgs.writeShellScript "ssh-keygen" ''
    export SSH_SK_PROVIDER=${lib.escapeShellArg cfg.provider}
    exec /usr/bin/ssh-keygen "$@"
  '';
  runtimePath = types.addCheck (types.strMatching "/[^[:cntrl:]]+") (s: !(builtins.hasContext s));
in
{
  options.dotfiles.signing = {
    handle = mkOption {
      type = runtimePath;
      description = "Absolute runtime path to the SSH signing identity or key handle.";
    };
    publicKey = mkOption {
      type = types.strMatching "(ssh-ed25519|ssh-rsa|ecdsa-sha2-nistp(256|384|521)|sk-(ssh-ed25519|ecdsa-sha2-nistp256)@openssh[.]com) [A-Za-z0-9+/]+={0,2}";
      description = "SSH public key algorithm and payload, without a comment.";
    };
    provider = mkOption {
      type = types.nullOr runtimePath;
      default = null;
      description = "Optional security key provider for the system SSH tools on macOS.";
    };
  };

  config = {
    assertions = [
      {
        assertion = cfg.provider == null || pkgs.stdenv.hostPlatform.isDarwin;
        message = "A custom signing provider requires macOS.";
      }
      {
        assertion =
          builtins.isString email && builtins.match "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+" email != null;
        message = "Set one Git user email without patterns for the SSH signing principal.";
      }
    ];
    programs.git = {
      enable = mkDefault true;
      signing = {
        format = mkDefault "ssh";
        key = mkDefault cfg.handle;
        signByDefault = mkDefault true;
        signer = mkIf (cfg.provider != null) (mkDefault (toString signer));
        allowedSigners = mkDefault ''${email} namespaces="git" ${cfg.publicKey}'';
      };
    };
  };
}
