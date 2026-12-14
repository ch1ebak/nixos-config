{
  config,
  lib,
  pkgs,
  ...
}:

{

  environment = {
    systemPackages = with pkgs; [
      emacs-pgtk
      gcc
      gh
      libgcc
      tree-sitter
      # lsp
      bash-language-server
      harper
      jq-lsp
      lua-language-server
      nixd
      # formatter
      beautysh
      jq
      nixfmt
      shellcheck
      stylua
    ];
  };

}
