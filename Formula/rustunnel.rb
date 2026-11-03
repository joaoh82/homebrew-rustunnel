class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.8.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.7/rustunnel-v0.8.7-aarch64-apple-darwin.tar.gz"
      sha256 "eac3b0b2b1e5203e2226711cf218e53a34ce4de90a27d01a7b243193ecb1b53b"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.7/rustunnel-v0.8.7-x86_64-apple-darwin.tar.gz"
      sha256 "98f246c4d4bc7fb8ffd6fc4b035ad83c64874e58d4250674b54f1bda8ea64d6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.7/rustunnel-v0.8.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6202350f4e6208f4045bf89da3515b2af50dd9011b765cfa2cc714b7eb68e8da"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.7/rustunnel-v0.8.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb00f31b1ba127d80a56f2b608caa56755601af529ab665e52b44f7076cb7fb0"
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
