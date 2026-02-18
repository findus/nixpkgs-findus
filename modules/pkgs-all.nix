{
  perSystem =
    { pkgs, ... }:
    {
      packages = {
        zpool_influxdb = pkgs.callPackage ../pkgs/by-name/zpool-influxdb/default.nix { };
      };
    };
}
