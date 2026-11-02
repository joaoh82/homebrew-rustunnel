class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.8.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.6/rustunnel-v0.8.6-aarch64-apple-darwin.tar.gz"
      sha256 "2ca6df433919a3dfb08299f70d33e00171caefa82b97bbad785a2de7750b1f3b"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.6/rustunnel-v0.8.6-x86_64-apple-darwin.tar.gz"
      sha256 "80368f6125f41a68b5588688b9c2e30ccdc4ffc691b71674370778ec352c7d3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.6/rustunnel-v0.8.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fef5451baa55ecdb15f5514fad9cf74b2ee3385fa1e0c90496fecb8b8cdcb4bc"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.6/rustunnel-v0.8.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "67c819016e8c024187b4113e8f9026c52f678467850ac1f7c7e9fd2012104bdd"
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
