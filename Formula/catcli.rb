class Catcli < Formula
  desc "CAT CLI - data tests from the command line"
  homepage "https://docs.justcat.it/"
  version "3.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://docs.justcat.it/releases/cat-cli-3.3.0-osx-arm64.tar.gz"
      sha256 "1266fc9a1a75b07f54d9b77a311ea19a7276ef19a8c65c993f0aa8be448d04b5"
    end
    on_intel do
      url "https://docs.justcat.it/releases/cat-cli-3.3.0-osx-x64.tar.gz"
      sha256 "7eb48fae055e3b36d8b3cdf0c00817cf1d67a522361d9d870f86a1b2c31bf4d0"
    end
  end
  on_linux do
    on_arm do
      url "https://docs.justcat.it/releases/cat-cli-3.3.0-linux-arm64.tar.gz"
      sha256 "29e068cc797634300465a5ba43f84fb95c1f56a0527a5fe9a5a036ac24f32043"
    end
    on_intel do
      url "https://docs.justcat.it/releases/cat-cli-3.3.0-linux-x64.tar.gz"
      sha256 "45a67ce338d170223e63a2dae6678751ca17e00e4be0c759235bf267ee0182e6"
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
