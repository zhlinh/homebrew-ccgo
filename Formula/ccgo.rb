class Ccgo < Formula
  desc "A high-performance C++ cross-platform build CLI"
  homepage "https://github.com/zhlinh/ccgo"
  version "3.10.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-apple-darwin.tar.gz"
      sha256 "1e740facfeb3685b5cc23d23cc2252233f775a818bac6f90521a526e046c2552" # darwin-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-apple-darwin.tar.gz"
      sha256 "8708061b0dddccaf146847c8f56ebac003515561d6c25081ef94c9e7cf59f725" # darwin-x86_64
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "86badd24a2095d60df727604f09b3afc3a95402d1974e83945039a3b76ef94e2" # linux-arm64
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhlinh/ccgo/releases/download/v#{version}/ccgo-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c90a743b41841bfa44f4370e1b5a0af49d6556965a57f7ee4cd0d9c8d7c8afbe" # linux-x86_64
    end
  end

  def install
    bin.install "ccgo"
  end
end
