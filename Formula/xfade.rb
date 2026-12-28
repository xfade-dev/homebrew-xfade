class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.21.0/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "9705426c17b53152a89a90a1fc79cdbb218e11aabf8b68eed4f80474177123cc"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.21.0/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "63c09bbbfcb47f94b7dd269673943046d325a664d3a15e1aa5dedbea19a3bd0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.21.0/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f89bc59255299578349dfd4f2326eb3f3ce415d98f0b40fa75e5869bf195641"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
