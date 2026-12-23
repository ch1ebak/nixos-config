{
  config,
  lib,
  pkgs,
  ...
}:

{

  environment = {
    systemPackages = with pkgs; [
      gcc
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
