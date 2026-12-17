{
  stdenv,
  cacert,
  curl,
  zstd,
  gnutar,
  version ? "3.26.0",
  hash ? "sha256-Y+LzuhkEwPlEGDUW4xtN6sCcIELOm+3x9V18XpRA/1Y=",
}:

stdenv.fetchurl {
  name = "kata-kernel-${version}";
  url = "https://github.com/kata-containers/kata-containers/releases/download/${version}/kata-static-${version}-arm64.tar.zst";
  inherit hash;

  downloadToTemp = true;
  nativeBuildInputs = [
    pkgs.zstd
    pkgs.gnutar
  ];
  postFetch = ''
    mkdir -p "$TMPDIR/extract"
    tar --zstd -xf "$downloadedFile" -C "$TMPDIR/extract" ./opt/kata/share/kata-containers/
    cp -L "$TMPDIR/extract/opt/kata/share/kata-containers/vmlinux.container" "$out"
  '';
}
