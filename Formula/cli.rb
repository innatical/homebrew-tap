class Cli < Formula
  desc "Command-line for innatical's products"
  homepage "https://github.com/innatical/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.2.0/inn-macos-universal"
      sha256 "abef8ce8a329aaa71aaf17af05fde2b378d099cf3be2ffb9c3eaafe70f0b7b70"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.2.0/inn-macos-universal"
      sha256 "abef8ce8a329aaa71aaf17af05fde2b378d099cf3be2ffb9c3eaafe70f0b7b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.2.0/inn-linux-aarch64"
      sha256 "84edcea0c49444a3d65cf509b730e09aa5e29ed0e5b333d3e2851935da4c173a"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.2.0/inn-linux-x86_64"
      sha256 "bded3906c9dede3d5d4dec226a0451dbda1d2eb7d147d4449bf72f6a65967d9c"
    end
  end

  def install
    bin.install Dir["inn-*"].first => "inn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inn --version")
  end
end
