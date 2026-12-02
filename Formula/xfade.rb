class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.17.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "64c39252ae763dca55070a23d0c42c525297402d97a1834d8d6b4ec4bb553f9d"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.17.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "cff64b7a525c82f2f6efeae2b28cec6464b7977046bb65dac74509cf6066aa54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.17.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e53e4987ed2c76265de5e79353109a579e929adddf1339ccd1604f29313aa534"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
