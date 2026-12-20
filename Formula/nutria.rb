class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.44.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.44.0/nutria-v0.44.0-darwin-arm64.tar.gz"
      sha256 "244b5a9d76a34b3f570f413c1a1b856dd1a90c470acc363b460a53c1fb1da009"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.44.0/nutria-v0.44.0-darwin-amd64.tar.gz"
      sha256 "40a41cc0df82a838f113620e66ddc109c3116d3af76ff2635d1755cf371046d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.44.0/nutria-v0.44.0-linux-arm64.tar.gz"
      sha256 "843be75908db15a6ca75f1191418395e22ad4138f1d74fd2d07c4f44b15aa888"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.44.0/nutria-v0.44.0-linux-amd64.tar.gz"
      sha256 "ebd5a5ce15bbf7f57c02fdb48dc176478e19a832bf5e8ff926ba3ddffb9ad1c1"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
