class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.3/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "6331ebea12f2844ec6800e8695c7379c1ba439a9be220a96f819b7cd147a7c3c"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.3/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "3fe27b00b57e305734966f11093c823da99592de5526af0df85771c6620ae7d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.3/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd687ea595223834d05183df03095e131c919597d32fbdceed7e683eb8a7a7b6"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
