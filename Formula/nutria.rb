class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.37.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.37.0/nutria-v0.37.0-darwin-arm64.tar.gz"
      sha256 "1ddd9b061c9305719c843f5834c692bb05af9a01c04c69354ab2b324abd96d36"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.37.0/nutria-v0.37.0-darwin-amd64.tar.gz"
      sha256 "c33f0d0e18b724fc77e5dfcf81ae9d42ec9deda2f01661eec846670a61b03c7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.37.0/nutria-v0.37.0-linux-arm64.tar.gz"
      sha256 "934d1c540141d8b2c508aa7447691ff115cf0f31504957feffc1ed05ee704bf5"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.37.0/nutria-v0.37.0-linux-amd64.tar.gz"
      sha256 "2ff4caceb0d5cffcffa5d61e613da6a41212b315c1399df4f6380c5ef15861eb"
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
