class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.42.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.42.0/nutria-v0.42.0-darwin-arm64.tar.gz"
      sha256 "750903550cf3a244d0f178b27b1d4d67bbd62f2009274517a46b0f38a2451867"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.42.0/nutria-v0.42.0-darwin-amd64.tar.gz"
      sha256 "3fa6a8ad5d05f6a4abc6aa0cecd1be52039d020a306d6a26bae75fc427d5e741"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.42.0/nutria-v0.42.0-linux-arm64.tar.gz"
      sha256 "6919726edd0cfb6d04bb0455fd1b96e3008da63cb82343bea0de690fbc5bcc11"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.42.0/nutria-v0.42.0-linux-amd64.tar.gz"
      sha256 "6156543e8e149d7687abaa63f0954d6ff1e407601214b6947d4731931cfd0d12"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE"
  end

  test do
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
