class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "c91d07e076d7b79e2eb6b9f1a5db72bd190f9fe3be3f2f77a752256e5c9e8c1b" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "53bb30efb13c9bee3656975faf06af6aabd0355a1e895e5134e791cdb19ac333" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c4edd3853e3df89ccf9d59cf6257110b17cdf4a0dc27b32a96c2ce358f6b067" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c079447d1744d2f136c8665ff00d76b500c5e759fe73173866e4841b5de4f945" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
