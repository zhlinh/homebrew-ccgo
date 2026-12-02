class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "f82ac0e29ff3a3f810f073667addc57a5d65f3267ac07e61f03b95034b042629" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "322d6cd0ffdc53bf34c08d28bf87562f6f3ba3ecbf5a67f5cf2764fd49d7d835" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d68e54496944130e1a2053a24fd141b9736722690009148c724940eb4c2383d1" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c6b3331f9a05cfe3f0f07499bb5f9058776738545a74e9dee12f0d47ea7d263" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
