class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "ec753f9e8dc7a5d8dc38e32374193bcde0e3946d4a84470aafe2677eb6321eef"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "5ce14490031d1ed62a156885353682c6a39f57d8e861c82d37c35621a167987a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b271d219c5bb17a8f385cc74301e17db3fd435ea522165e152974d8738b3a30"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
