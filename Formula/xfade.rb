class Xfade < Formula
  desc "Vendor-neutral, zero-raw-key gateway for AI coding CLIs"
  homepage "https://xfade.dev"
  license any_of: ["MIT", "Apache-2.0"]

  # This formula belongs to the standalone tap repo homebrew-xfade; url/sha256 are updated after each release.
  on_macos do
    on_arm do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.2/xfade-aarch64-apple-darwin.tar.gz"
      sha256 "65b031a8f88d9a04db9a80cb4fa2a42f83bb8c8ce6daa883946cf2c1fd80668e"
    end
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.2/xfade-x86_64-apple-darwin.tar.gz"
      sha256 "cc01d3700707eb63cc3df523412df01e2b7b0dd23a1cb62cf2ca64b78ce6da21"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xfade-dev/xfade/releases/download/v0.18.2/xfade-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9de2331e92d69ac92522f28dd7ee1704d926d1df37dde080ca53b7f3e80a4d6a"
    end
  end

  def install
    bin.install "xfade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfade --version")
  end
end
