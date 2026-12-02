class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "745dfbf35998045057aef15ded9ce59f38e0c5d1a05265260214909f1474eb75"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "3b5a6f4546557275adf8fb2d9647dda7a090e56a18ded3dca6798a91b4160be9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2367137cadfda908e5ef9f3e194b40ae77c2fcb7e68938ed9b8eaf049b5b55d8"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
