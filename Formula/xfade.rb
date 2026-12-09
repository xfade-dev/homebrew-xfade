class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.5/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "12aed49c75c81edb2b73a24f8829fa2c1214047f9d55ea262d575aed3df47860"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.5/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "52b5642072a6a92abb6e8fc482b9381439dcc7db6f7a429e17c958c44ca7f658"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.5/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86ef2ac641907428d5a0096a451bbdd8e76c2a1ad41bc58dda35d60ee4e82485"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
