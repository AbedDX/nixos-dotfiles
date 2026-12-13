{
  config,
  lib,
  ...
}:
let
  cfg = config.workstation.zram;
in
{
  options.workstation.zram = {
    enable = lib.mkEnableOption "zstd zram swap with heavy-user sysctl tuning";

    memoryPercent = lib.mkOption {
      type = lib.types.int;
      default = 50;
      description = "Maximum percentage of RAM allocated to zram swap";
    };
  };

  config = lib.mkIf cfg.enable {
    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = cfg.memoryPercent;
    };

    boot.kernel.sysctl = {
      "vm.swappiness" = 180;
      "vm.page-cluster" = 0;
    };
  };
}