class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.8.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.10/rustunnel-v0.8.10-aarch64-apple-darwin.tar.gz"
      sha256 "efc0a8fe4d0a3192a80a9c1c40843352fa185ddfcf3a84ea8021eefc3f98753e"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.10/rustunnel-v0.8.10-x86_64-apple-darwin.tar.gz"
      sha256 "6d2afb3c0e522b4d330aeaf044ba044c3c508fe4b50d5a5b6a35ca766ebe47e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.10/rustunnel-v0.8.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89fe76753a10adc6d335cfdb7c7303a20d14ca04999a5ba8c0916782194e1608"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.10/rustunnel-v0.8.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "579b7d4933b608ab1d2e7471237e9f77a90db0b3874c777f49e702ed34473de6"
    end
  end

  def install
    bin.install "rustunnel"
    bin.install "rustunnel-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustunnel --version")
  end
end
