# SPDX-License-Identifier: MPL-2.0
# Require a runtime filename. A Nix path or a string with store context can copy host data.
lib: lib.types.addCheck (lib.types.strMatching "/[^[:cntrl:]]+") (s: !(builtins.hasContext s))
