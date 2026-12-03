class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "cdb8abeab7cf2544896fc08671273bbab8b88b198b7a144c404bf55702acc433" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "5df12626c3b431e5498907bcbc5248d039256a33ab825a58a916e6f099764883" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "008011523346d1acbd396c2aa50a5d1e12ba6d9a4fbfceddb7f1c6b23bd6962d" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d7ba118dc7ae454a692dddd13530d6e6839ff4ba4fdb5007211712d12fca9b7" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
