class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "729591852b036a5f78cf5ce6749db36d481fe8dca801d5c957ed52bc8f382a60" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "78af172d882c7d8d8543ea05969f92068cc979dbbbbb755c34e5a3f9ce749b37" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5840a351b14343d56e6bcd06a6a790878114cb280a55891b536bab431444c0e" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00893fdbb52f1871cd2214da6f0fa3be4389251a2539fadada62129bca6d75cf" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
