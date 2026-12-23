#!/usr/bin/env bash
# Writes Formula/cli.rb for the latest inn release.
set -euo pipefail
cd "$(dirname "$0")/.."
releases=https://github.com/innatical/cli/releases

latest=$(curl -fsS --retry 3 -o /dev/null -w '%{redirect_url}' "$releases/latest")
tag=${latest##*/}
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "inn has no release yet" >&2; exit 1; }
sums=$(curl -fsSL --retry 3 "$releases/download/$tag/SHA256SUMS")

build() {
    local sum
    sum=$(awk -v name="$1" '$2 == name { print $1 }' <<<"$sums")
    [[ "$sum" =~ ^[0-9a-f]{64}$ ]] || { echo "$tag has no checksum for $1" >&2; exit 1; }
    printf '    url "%s"\n    sha256 "%s"' "$releases/download/$tag/$1" "$sum"
}
macos=$(build inn-macos-universal)
arm=$(build inn-linux-aarch64)
intel=$(build inn-linux-x86_64)

mkdir -p Formula
cat > Formula/cli.rb <<EOF
class Cli < Formula
  desc "Command-line for innatical's products"
  homepage "https://github.com/innatical/cli"
  version "${tag#v}"
  license "MIT"

  on_macos do
    on_arm do
${macos//    /      }
    end
    on_intel do
${macos//    /      }
    end
  end

  on_linux do
    on_arm do
${arm//    /      }
    end
    on_intel do
${intel//    /      }
    end
  end

  def install
    bin.install Dir["inn-*"].first => "inn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inn --version")
  end
end
EOF
