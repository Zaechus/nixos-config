{
  rustPlatform,
  fetchFromGitHub,

  pkg-config,

  aws-lc,
  openssl,
}:

rustPlatform.buildRustPackage rec {
  pname = "ley";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "Zaechus";
    repo = pname;
    rev = "d3ed62cf973e227a67217c0222272ccf33c2962f";
    hash = "sha256-VdwoBk9zrUttZmtpkqYslKVn2H+s7BRbnOVYNd3rERU=";
  };

  cargoHash = "sha256-DW3y44USaMKMfsHM092RkehQYeuEq28bF/pf8tthd8s=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    aws-lc
    openssl
  ];
}
