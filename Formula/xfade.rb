class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "f5b8d5f6f6b6b618a2e232739b90faad6224ac955195625d215c0683985c158b"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "a6aa74d24dd19314e69908a1dd7e80ef265e2899ebc607bb97fc74f74ffcaf03"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14737d151be3c8bc739bf29d8e53fb974ee261aba3b8a00129855607c2c3917d"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
