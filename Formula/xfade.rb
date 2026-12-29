class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "d35b6640035e98c973e30debe83970112722d2967292ac3749ccd353913de1e9"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "77dba1a1af69bda7b5e74c85979ce530f239948459d1caddb169303aa662c04b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d36dc6773ac6d31b64ddede71b18b4160919bcc42b12155fcbb000139cf3c3e"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
