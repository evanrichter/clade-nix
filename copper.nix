{
  fetchurl,
  getopt,
  libffi,
  libllvm,
  ncurses,
  stdenv,
}:
stdenv.mkDerivation {
  pname = "copper";
  version = "0.9.0";

  src = fetchurl {
    url = "https://tibleiz.net/download/copper-9.0-src.tar.gz";
    hash = "sha256-P6CuAeO7y69uDvkivaSX/8EHkihgk3/Co7K0Skg4ApI=";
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
