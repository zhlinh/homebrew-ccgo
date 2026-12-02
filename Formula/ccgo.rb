class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "bfe4b6a0f5dd4beaf84a2ca630d09938ea757ea1520107e7f34902b43b8ac01d" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "dbd6118d6bfb3e4022dde79c7dd076f3442379ef4b69edb1345855305ac9eb98" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "710f6fffe0eb2f3d1b25d6a6fc8c1194c71ce304d9420b0e7070a796c27392d5" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "15fd41777e2bb3d9bc2313aedfe12c59deb16a9a07233d5af3f7dccbeb45bd4e" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
