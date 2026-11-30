class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.2/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "3adb6ac7dd390a045e20386dd138732ae5d4317785abd83eb7ccc9dbc1f4859b"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.2/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "8bfc2fffdcb7a2048563aa288cef6f540d19c8aed73df92c3761788e8fd9594c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.2/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b0a1ae02ee5b9a4b1ae2ed29ea4ee2033ea451fa71df2dda07a584ee7b2c720"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
