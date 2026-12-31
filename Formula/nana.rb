class Nana < Formula
  desc "Lightweight terminal text editor"
  homepage "https://github.com/mkhrfm/nana"
  version "2026.1231.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "326a944724f6f646dca4d6e8f317e4f76eff2dfcf722272413d493c202004a27"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/mkhrfm/nana/releases/download/v#{version}/nana-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "6cd115674c8e6dbdd2cac773005d0f7e1d6d913116a3779c48a71bd3e55ba41b"
  end

  def install
    bin.install "nana"
    pkgshare.install "LICENSE", "THIRD-PARTY-NOTICES", "Cargo.lock", "licenses", "assets"
  end

  test do
    assert_equal "nana #{version}", shell_output("#{bin}/nana --version").strip
  end
end
