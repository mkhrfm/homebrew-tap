class Nana < Formula
  desc "Lightweight terminal text editor"
  homepage "https://github.com/mkhrfm/nana"
  version "2026.1230.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "61502c4516a52f830998942248bfae9974e7e54aa96358f6dd8b78f3b7aa69b8"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "e2555dd4b69be19af3efc137dfd2a30ef7d0a43f412f9047fd63c61fb1833c00"
  end

  def install
    bin.install "nana"
    pkgshare.install "LICENSE", "THIRD-PARTY-NOTICES", "Cargo.lock", "licenses", "assets"
  end

  test do
    assert_equal "nana #{version}", shell_output("#{bin}/nana --version").strip
  end
end
