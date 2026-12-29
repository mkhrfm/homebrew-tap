class Nana < Formula
  desc "Lightweight terminal text editor"
  homepage "https://github.com/mkhrfm/nana"
  version "2026.1230.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b80dd235ad30279870078fcfdb373ba6bc45a23a960ec9480660d938b6c0f9ca"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "dd48f2ec5fb81d84ade79489006c5d3867b489522947752728686e02ee30e531"
  end

  def install
    bin.install "nana"
    pkgshare.install "LICENSE", "THIRD-PARTY-NOTICES", "Cargo.lock", "licenses", "assets"
  end

  test do
    assert_equal "nana #{version}", shell_output("#{bin}/nana --version").strip
  end
end
