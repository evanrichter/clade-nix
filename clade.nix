{
  copper,
  fetchurl,
  getopt,
  python3,
  qt5,
  stdenv,
}:
stdenv.mkDerivation {
  pname = "clade";
  version = "0.10.0";

  src = fetchurl {
    url = "https://tibleiz.net/download/clade-0.10-src.tar.gz";
    hash = "sha256-yQf9sAkAmiwU12ojb+n4tZ/68EJ7g0tdxksq9/Zqw6Y=";
  };

  nativeBuildInputs = [
    copper
    getopt
    python3
    qt5.wrapQtAppsHook
  ];

  buildInputs = [
    qt5.qtbase
  ];

  preBuild = ''
    patchShebangs lib/ui/bin/copper-ui-genres
  '';

  makeFlags = "QINC=${qt5.qtbase.dev}/include with-local-libs";
  installFlags = "prefix='$(out)'";
}
