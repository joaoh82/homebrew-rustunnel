class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.8.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.8/rustunnel-v0.8.8-aarch64-apple-darwin.tar.gz"
      sha256 "deaf42dbeee020c80a669e5deee0035e905ea135333842ff55a1ba1807429579"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.8/rustunnel-v0.8.8-x86_64-apple-darwin.tar.gz"
      sha256 "fce606bda28df91ea04a91822d04a4f8b2584655997574a3eacf36f0db6c3048"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.8/rustunnel-v0.8.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e259430b2d5815983832806f9552bddfeb7e72491ce796ba14d38f01a16e4d45"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.8.8/rustunnel-v0.8.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2a942af1563902bd8b6c1da619fb9dc482e55004a83caa6b336e1d6d83a5df8"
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
