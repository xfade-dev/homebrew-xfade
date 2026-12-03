class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.3/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "2f5311432134e4106d375a42e69e5acdbef9ab4dedea81d16936e435b533a532"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.3/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "6cf51f3d7bce4d6597fda80a810a5a67ae5bbdc12b16c73661f7d57dcb2850c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.3/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eaf1050390c1eb98d81373852c94d0e466287501ae9812b31bbd2fbfef435a5"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
