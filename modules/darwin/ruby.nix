{...}: {
  homebrew.brews = [
    "autoconf"
    "gmp"
    "jemalloc"
    "libsodium"
    "libyaml"
    "openssl@3"
    "python-setuptools"
    "readline"
    "vips"
    {
      name = "libiconv";
      link = true;
    }
  ];
}
