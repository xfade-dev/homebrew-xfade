class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.2/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "923b479b62ac187ae096b8b7d40ce086470ba65156e96ec96e0f1d0312c73b0b"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.2/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "049c459475110c84be6d348a216eeb09d5fd88df9d9ea2ef3d5ba511905dd965"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.2/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d19bfb901a84c05cec0fcfdcf9e7572e0728aa2ded47e69e45aca0a9ceb014b"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
