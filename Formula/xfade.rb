class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "dca998e088a8dc4a941c5a6ba492079be20ff4ebc99d52c5363a816a1966dd72"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "b65791d80da9bca46188a264ee9cb4fb26c9b7d6e6e767ba825e59ca1358790c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.22.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d588e1656e6abba8dc0d6a7d067f329b7567ce9bfe127e238814d36c0a483c8"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
