class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.3/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "97478d508e2e35b9a66eaf61ea420011e1db58b0c7ca1b5f38187e0726c01c53"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.3/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "379d932a2a4661d10d3105e82ee7e08649e9ba3e76fbf5d14e49c026638e4d4b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.3/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b2332ec6c89d676137b57870dc63a98fc57064861f18204f5e1cba4a8e27c0f"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
