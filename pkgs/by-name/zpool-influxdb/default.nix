{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
  pname = "zpool_influxdb";
  version = "0.0.2";

  src = pkgs.fetchgit {
    url = "https://github.com/richardelling/zpool_influxdb";
    rev = "8821a5125ee16a5d679979bbb7107511b1b4671d";
    sha256 = "sha256-pUKKyD5AGglCPb6p5T+vgVhVZwoMd/YpMDED7dqNWsc=";
  };

  patches = [ ./fix-zfs-2.4-compat.patch ];

  nativeBuildInputs = [ pkgs.cmake ];
  buildInputs = [ pkgs.zfs_2_4 ];

  cmakeFlags = [
    "-DZFS_INSTALL_BASE=${pkgs.zfs_2_4.dev}"
  ];

  NIX_CFLAGS_COMPILE = "-D_LARGEFILE64_SOURCE";

  installPhase = ''
    install -Dm755 zpool_influxdb $out/bin/zpool_influxdb
  '';
}