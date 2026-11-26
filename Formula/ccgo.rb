class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "af5b243f1078f1873c1731801804bdf46b6385fcdb6a5c8a25401526cab18f5a" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "5c76aa92e2ddcda6f17803843ebcbbe17746cd34272c0517fbf03728991fe1e9" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54830ad505b113fd2b355b1d28f8724a0ff06f39cc1c357e4a2e2df815c88292" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e96e0d90d609ae3a03265128abeab97040b1c172009a9f08e82b29d2708869de" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
