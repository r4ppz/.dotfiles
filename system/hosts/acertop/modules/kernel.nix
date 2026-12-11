{ config, pkgs, ... }:

{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
  };

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;

    kernel.sysctl = {
      "vm.swappiness" = 100;
      "vm.vfs_cache_pressure" = 50;
      "vm.page-cluster" = 0;

      "net.core.default_qdisc" = "fq";
      "net.ipv4.tcp_congestion_control" = "bbr";
    };

    extraModulePackages = with config.boot.kernelPackages; [
      acer-wmi-battery
    ];

    kernelModules = [
      "acer-wmi-battery"
      "tcp_bbr"
    ];

    kernelParams = [ "intel_pstate=active" ];

    # Set the 80% charge limit automatically when the module loads
    extraModprobeConfig = ''
      options acer-wmi-battery enable_health_mode=1
    '';
  };
}
