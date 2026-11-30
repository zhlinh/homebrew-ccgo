class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "d49e03da1aabc2d1c1ca05c53d929ec2d5eddb80e4c5ca5f44212b52c328015b" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "02ab4fff6d4f5a5a5590b65e4386efceca4783ee714404ac6a29083aeeda7972" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7fa357d02a85f6cbdaa333cdc5113a28e6f57cb9e7ef8b9c65c3a2145b64794" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32e9810a4109f7be026db49b99fbdd2a92ba292228d149f526cf18b7960bf7be" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
