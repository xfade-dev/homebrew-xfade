class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "ea79f6c7a43289934b96a110050bc251cf351c7050b8e84a3a5749efd3e2335c"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "24a6503a2ce67e134174bf60824ff3c2f4d73d3aa3e4d439bf94dd951807e356"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00df7fd14cf2f2ae6f1212978b7eb5c8404aadb236030c58986ad20e1ec8612f"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
