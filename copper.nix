{
  fetchurl,
  getopt,
  gcc14Stdenv,
  libffi,
  libllvm,
  ncurses,
}:
gcc14Stdenv.mkDerivation {
  pname = "copper";
  version = "11.1";

  src = fetchurl {
    url = "https://tibleiz.net/download/copper-11.1-src.tar.gz";
    hash = "sha256-NdDefKZdke3o3nJRtCsuZ2yu7HTZ4l5D2l1zC5q0gtI=";
  };

  buildInputs = [
    libllvm
    getopt
    libffi
    ncurses
  ];

  preBuild = ''
    patchShebangs scripts/copper
  '';

  installFlags = "prefix='$(out)'";
}
