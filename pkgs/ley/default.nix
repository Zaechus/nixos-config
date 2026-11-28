{
  rustPlatform,
  fetchFromGitHub,
  perl,
}:

rustPlatform.buildRustPackage rec {
  pname = "ley";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "Zaechus";
    repo = pname;
    rev = "352a6de2506586962e136fe78d3221c5ce08949c";
    hash = "sha256-uS8o4/F0I6IOsMyH0CKm+rM6K6fpj9oo5ks56Fde15c=";
  };

  cargoHash = "sha256-UhJEqfNcWdGWltgQQlR5TIPItIIksltCcFtmBcEnmq8=";

  nativeBuildInputs = [
    perl
  ];
}
