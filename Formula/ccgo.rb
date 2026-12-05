class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "b60014c60ee7fd810e6ef43f2b80239bc34518777dd540ea01eb85199f6ffeec" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "05e1586d389a58b19cd2c42c6fa8ee487f59010edcc488e4cd7e0e5ba4ebb485" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4cfa4d90fa728d5f1fa43e7dfa8e48503725fce627fa77beaaf1642f3d88558d" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5df9f7bdf20f60f3c5bad6afc127525cfb513d32814a69ed82d4f5230dc8137b" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
