{ pkgs, ... }: {
  enable = true;
  settings = {
    init.defaultBranch = "main";

    core = {
      editor = "vim";
      pager = "${pkgs.delta}/bin/delta";
    };
    branch = {
      autoSetupMerge = "inherit";
      autoSetupRebase = "always";
    };
    delta = {
      line-numbers = true;
      navigate = true;
    };
    diff = {
      colorMoved = "default";
    };
    fetch = {
      prune = true;
    };
    interactive = {
      diffFilter = "${pkgs.delta}/bin/delta --color-only";
    };
    merge = {
      conflictstyle = "diff3";
    };
    pull = {
      rebase = true;
    };
    push = {
      autoSetupRemote = true;
      default = "current";
    };
    rebase = {
      autostash = true;
      autosquash = true;
    };
  };
}
