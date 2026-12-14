class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.1/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "cda4214af57737f5255b8a5dfdcb028894375cdd713844fb35316cfc03c1934e"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.1/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "ab97193ddee6918e9c23490fcefd83ed25c6324de1005843fffaf1584b5efb53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.19.1/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05026daf127bb4cff9c6332d156fc82db2e707d83198fdbdbd104833b1ae40ac"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
