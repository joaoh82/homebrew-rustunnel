class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.8.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.9/rustunnel-v0.8.9-aarch64-apple-darwin.tar.gz"
      sha256 "20e6e5f3a68dca3954893bcc1d7f124a3adb62ff226866351c27a4e46db8d404"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.9/rustunnel-v0.8.9-x86_64-apple-darwin.tar.gz"
      sha256 "a72023ba545f1bb21be3e491186d27c72d7e26146a6cf1f96725d1ae676874c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.9/rustunnel-v0.8.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6a73f3bf485eea0148fc8f480195efebf4c5252248d1dc1d26a96d413b36615"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.9/rustunnel-v0.8.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b16feffb253ddd4d231d4827e6b0fe3cda73d20bc210823547a3555fc287c3d"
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
