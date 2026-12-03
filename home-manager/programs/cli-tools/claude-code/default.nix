{ config, ... }:
{
  programs.claude-code = {
    enable = true;
    mutableSettings = true;
    skills = ./skills;

    settings = {
      "statusLine" = {
        "type" = "command";
        "command" = "~/.claude/statusline.py";
        "padding" = 0;
      };
    };
  };
  home.file."${config.programs.claude-code.configDir}/statusline.py" = {
    source = ./statusline.py;
  };
}
