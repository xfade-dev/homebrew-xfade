class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "3e50385c03d1f5f62b0c8088754d324af567b27835fdf3a69c93a36502ac9edb"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "adb59c6ae828e3db2e317a1b53a164c6a2463222fbfb30c889b25b5d587f0a59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.15.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4aad6082d2e13ad140ddee604c38bfa3be371d14ffc3d18855375ba457cd70ab"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
