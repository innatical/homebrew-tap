class Cli < Formula
  desc "Command-line for innatical's products"
  homepage "https://github.com/innatical/cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.1.1/inn-macos-universal"
      sha256 "c32a3085ad3bc4ad32c1c22bd98900b1619403b9f4b8817e05f15d1c1a60b342"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.1.1/inn-macos-universal"
      sha256 "c32a3085ad3bc4ad32c1c22bd98900b1619403b9f4b8817e05f15d1c1a60b342"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.1.1/inn-linux-aarch64"
      sha256 "4206decb5bf6b27f74f4b9204d201a16e94572a7ae2e409a8d81f7e4c8341ef4"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.1.1/inn-linux-x86_64"
      sha256 "88fa1beade4cdc84cc9d4a0e73090a33d5f39752481230be3335b0ee37e42dec"
    end
  end

  def install
    bin.install Dir["inn-*"].first => "inn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inn --version")
  end
end
