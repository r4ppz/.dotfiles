_:

{
  fileSystems."/mnt/SHARED" = {
    device = "/dev/disk/by-uuid/2AFE9FF83A7A94B4";
    fsType = "ntfs3";
    options = [
      "rw"
      "uid=1000"
      "gid=1000"
      "dmask=0022"
      "fmask=0133"
      "noatime"
      "nofail"
      "x-systemd.automount"
      "x-systemd.device-timeout=15s"
    ];
  };
}
