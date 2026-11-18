class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "72990f9b6ee0dccef34ad6b575b13197b4fc9144d46e278832efafe1a84b77de" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "3b38b30e167577cb21690d912600fdadb4e6dd901478502198102d657fefd9ba" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b62599ceb6f1f3eea32f1cc48c84f47ef66d3410322f105e8b87eebf23af31d" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a01ebf5b77e36c5e3ff622c548f63ed6084bc511233461812ffaf4b56d28594" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
