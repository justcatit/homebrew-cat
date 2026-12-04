class Catcli < Formula
  desc "CAT CLI - data tests from the command line"
  homepage "https://docs.justcat.it/"
  version "3.3.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://docs.justcat.it/releases/cat-cli-3.3.1-osx-arm64.tar.gz"
      sha256 "f77fc07f3008dcc4d38e4588930b6b6ee26ae1b5e2720f55bd475a15c7dcf787"
    end
    on_intel do
      url "https://docs.justcat.it/releases/cat-cli-3.3.1-osx-x64.tar.gz"
      sha256 "3324819a192df1eb71211b6353ad273c7f10613c7fabfa2174f6548cf83988d9"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.justcat.it/releases/cat-cli-3.3.1-linux-arm64.tar.gz"
      sha256 "2d04c222374f3001b75d15a99504ad6f1627101ceac920c98e19bb7dc1a6d838"
    end
    on_intel do
      url "https://docs.justcat.it/releases/cat-cli-3.3.1-linux-x64.tar.gz"
      sha256 "e300e9da0b82fba827ea48027aa5fa35f6eeed00830704eea0468c3c555e26f1"
    end
  end

  def install
    # catcli, its native libraries and Assets/ must stay together: the bundled project
    # templates are located relative to the executable's own directory.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"catcli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/catcli --version")
  end
end
