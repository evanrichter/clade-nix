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
  version = "0.9.0";

  src = fetchurl {
    url = "https://tibleiz.net/download/clade-0.9-src.tar.gz";
    hash = "sha256-D9OhEKLXgPsocUFuA4xfHYpwvJWChGU8+UsAmVjgXBo=";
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
