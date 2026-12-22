# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
pkgs.runCommandLocal "messages"
  {
    nativeBuildInputs = [
      pkgs.gitMinimal
      pkgs.gitleaks
      pkgs.cocogitto
    ];
  }
  ''
    export HOME="$TMPDIR"
    # Nix gives the builder a terminal, so the hook's `git diff` would start a pager.
    export GIT_PAGER=cat
    git init -q repo
    cd repo
    cp -R ${self}/.githooks ${self}/.gitleaks.toml ${self}/.gitleaks-messages.toml .
    git config core.hooksPath .githooks
    git config user.name "Jane Doe"
    # Assemble the samples here so the source scan does not report this file.
    address="jane@ordinary""mail.org"
    git config user.email "$address"
    token="ghp_$(printf sample | sha256sum | cut -c1-36)"

    git commit -q --allow-empty --signoff -m 'fix: accept a contributor'
    git log -1 --format=%B | grep -qF "Signed-off-by: Jane Doe <$address>"

    reject() {
      if git commit -q --allow-empty --signoff -m 'fix: leak' -m "$1"; then
        echo "The message hook accepted: $1" >&2
        exit 1
      fi
    }
    reject "Use $token now."
    reject "Ask $address about it."
    reject "Signed-off-by: $token <$address>"
    reject "Signed-off-by: $address <$address>"
    printf '%s\n' "$address" >contact
    git add contact
    if git commit -q --signoff -m 'fix: add a contact'; then
      echo "The pre-commit hook accepted a personal address in a file" >&2
      exit 1
    fi
    touch "$out"
  ''
