class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "0bed8fc235ef5679a1e79e38d43b55a9cd6e2d9840914fce78ab427519f66a32" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "87e97cdc01c5409621b76a76701cc3b7f5f103c1de3ea99afd69e1b7dfd1698c" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a9fffabb47f5cb6233b617d2302a9e659e52c60713f96b12f70c75998224d70" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd8d732673867b7d2de763b5a007286699c043fab4ebb8cfa9e2fee0dae05385" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
