class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "33a706221007222bd5de5adb1c7e8298fcfe46124208fcaafddc37b42e8937dd" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "78bdd6a545f57d8aa26eb24344688f911e4198470e92e3945618233a1b55824a" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67bb24012d7c5ece88d86a483c3a7abdf5afbfb6cfbc084ec2c61220e80ced8d" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50fc823f0208429466b2b573f4d7b44f3084e90f00991c56b0859c7b0d71188b" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
