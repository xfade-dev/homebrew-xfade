class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.4/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "cc2fcb7139532e2edd41cda6411c06ad8e208ff5a3ece394a745ca258a27b0ee"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.4/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "5dc8f7252593499a872a219f854df9bf4e2dd5ffa63eb4137c185b6fa03022ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.4/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02de41cdb6a5e1de18cab98d61d06fa108efc7cedf73db7215289de7ab8a6107"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
