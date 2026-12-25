class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "6cc2d697f3fbdc8d7c3fea1fdaf9c37ccb33fef2298266057aa4e69dca549aff"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "0767566204843c290d00bfd34a106bc974826a49d7eb725612fc3e7185332df8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c60bd755305f45d01bdfc4e7fbebdf35464ace30618f0b656d33b98567e37f84"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
