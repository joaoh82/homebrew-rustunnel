class Rustunnel < Formula
  desc "Self-hosted secure tunnel client — expose local services through a public server"
  homepage "https://github.com/joaoh82/rustunnel"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.9.0/rustunnel-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "81ad9f046b2f950c8381fb80849cbbf74c81f152693e13d8326ac43ef48aaded"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.9.0/rustunnel-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "1c1da6607d113f6476932080ccf07027e14e2e676ee7dbf4bbe4beb32f8091fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.9.0/rustunnel-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc61713c599a51b45716bfaa08e214a15a8cc89f9171a5edad9206b09db6aa87"
    end

    on_intel do
      url "https://github.com/joaoh82/rustunnel/releases/download/v0.9.0/rustunnel-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0e6b8ad9d9c088e725f8a71dce2a780816657a3b8fcb1222b7d68c90a260e3d"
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
