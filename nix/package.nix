{
  lib,
  vimUtils,
  # Upstream has no releases; the flake passes the commit date.
  version ? "0-unstable",
}:

vimUtils.buildVimPlugin {
  pname = "flexoki-neovim";
  inherit version;

  # Only what Neovim loads, so changes to the README or screenshots don't force a rebuild.
  src = lib.fileset.toSource {
    root = ../.;
    fileset = lib.fileset.unions [
      ../colors
      ../lua
      ../LICENSE
    ];
  };

  meta = {
    description = "Neovim adaptation of the Flexoki color scheme";
    homepage = "https://github.com/kepano/flexoki-neovim";
    license = lib.licenses.mit;
  };
}
