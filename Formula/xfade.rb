class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.2/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "44b6837b97f386c21b59ebb9db3911e83a4d2266ec34570aa426687af20216c8"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.2/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "c840fcc6967658de8a2474bc847eedaecb5b0b63078184b35c8a324cd09024d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.20.2/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ae7054921aabebe0b1e2df017092eddecbd391bda2dea7e72cd2e131773bc78"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
