class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "1e2ba1e9d92820930d75c47b56e19b8a462d684451c8a1ca7bcc4f6163d23554" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "adddf1b082a5671ecd133b02e0d39953c8f23247fb192e308f069578fc99ed1e" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5b27e167d5722b1f499966865ded9fc61299dfd5e87d38353f1cf4845e515a8" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6cb427e2c8599429b2fa64e3fbefce54c62394bc3022a5a024d91fdf481d003" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
