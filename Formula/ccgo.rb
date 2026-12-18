class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.11.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "7397e2e2c51b3780efd8019ede09d1615307a6021ef475bb8745c788fae64ae2" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "7e2f9422ad216bafc744b474a733e432a3286908a313cb6c1f8b03ae9bca6af6" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b13fa224f0b2a4521be5b849f498955d18ca07878aa6bd3d940ef2479cd07a0" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31b9dc0057571ec04411ba556551a2c184af57eaa31e832142d819ab23aea8e4" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
