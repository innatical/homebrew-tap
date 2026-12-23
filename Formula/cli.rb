class Cli < Formula
  desc "Command-line for innatical's products"
  homepage "https://github.com/innatical/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.1.0/inn-macos-universal"
      sha256 "5ebf69d47c01387015a03cc790e69b094671fbfdd529b42bcec2f70493bfd222"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.1.0/inn-macos-universal"
      sha256 "5ebf69d47c01387015a03cc790e69b094671fbfdd529b42bcec2f70493bfd222"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/innatical/cli/releases/download/v0.1.0/inn-linux-aarch64"
      sha256 "7dd7af1379a412cfa75873ac88377a56bbe1424f4eb7432e5a61f5fc84c48205"
    end
    on_intel do
      url "https://github.com/innatical/cli/releases/download/v0.1.0/inn-linux-x86_64"
      sha256 "c0ce82add03b3a618585a68d778c4bc7eb7d4b20c38f96b684a0a6486019b3ef"
    end
  end

  def install
    bin.install Dir["inn-*"].first => "inn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inn --version")
  end
end
