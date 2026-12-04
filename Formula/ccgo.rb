class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "da671f5475248ecb5e83c52aa8329130ab2e034405841b9813331cc059e9f088" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "632713e1a8bb24a2c59a9a794b5d9444d91b42a4181dc83dc3e294e6dca30f94" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a375f74a528d01043ffb7dc7e8051bf15bc62c837ac30232f7affdf86994d0b6" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "804e68b0bad36ef35e9c757414b9e4aa22206872711d519004a0c68b31e9a3aa" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
