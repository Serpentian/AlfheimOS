{
  supertuxkart,
  fetchFromGitHub,
  fetchsvn,
  openssl,
}:

supertuxkart.overrideAttrs (old: {
  version = "0-unstable-2026-12-20";

  src = fetchFromGitHub {
    owner = "supertuxkart";
    repo = "stk-code";
    rev = "edc2278e2a02d5de7706a350239f95182783fce0";
    hash = "sha256-2QI+sOcQ9DUo1i1Kcf33UchF9P9Vyq0fpPKw9JVKlgs=";
  };

  # Master defaults to OpenSSL for cryptography.
  buildInputs = (old.buildInputs or [ ]) ++ [ openssl ];

  # Master needs assets newer than the 1.5 release (e.g. stk_noise_simplex.png).
  passthru = (old.passthru or { }) // {
    assets = fetchsvn {
      url = "https://svn.code.sf.net/p/supertuxkart/code/stk-assets";
      rev = "18627";
      hash = "sha256-bIn3BdtB/GaVpP6kNz0u/KbPT+s3nlUxoYIygnCbEVo=";
    };
  };
})
