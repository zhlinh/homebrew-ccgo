class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "37a749e835c13986f3dfe62cd01c4698e3331b38dc016dd5bc7b2faefbb64c7e" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "5652f95080a9e8bdf90140e3ecadea90d88f8649cddb76b74e3b9fcf92807c20" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e74f58cabf7b853c2128826314eb83969835ea595d0c39f535e92379295d2104" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9171e311cc36269cd9db5aeb8396297a1902e2b61b6009160784b71c676ccc91" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
