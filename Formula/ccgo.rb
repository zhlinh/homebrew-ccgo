class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "cbbfeff84576961720bc13801ecead74ef2afa88bd16251f063ea738b46c58a1" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "64569b95e20eb886f90b9b3928fe7f75d0ace3e36e5e39df0fe31e4473b07268" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79b4609bc5ec2962324cf3aa3fcac5de962303c40b82c111757319680cecc20c" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bf89edd6cd1827589e7eca199aa3e26a6669718c89129062d6c5dbeafa10c81" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
