class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "abe7d9fcad97ad5766f369f4d7c11e1f9d027e277170f4d5f0ccea224031b3f8"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "7f43f8057210281896a6e839a8a00cced1f684b0cc0d0a94cedf3a8613a924ea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.16.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5e96be40a83b3e62e1f45df78f3186bd2db26608402c1b6909f3ca9178d5310"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
