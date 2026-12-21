class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.46.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.46.0/nutria-v0.46.0-darwin-arm64.tar.gz"
      sha256 "d87c9dc84bd0ee5403355e2e59100fafef2e89a7765a560cf00b6c3931d66c4b"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.46.0/nutria-v0.46.0-darwin-amd64.tar.gz"
      sha256 "8ac79b3a8bf1bb1caded8646e72446c936940246fac6e365be2f153ad1583723"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.46.0/nutria-v0.46.0-linux-arm64.tar.gz"
      sha256 "ec5c14b7f18a873efa81355f4c2f15bd2b41bc998f1388f9757d5a61bd2f0bf7"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.46.0/nutria-v0.46.0-linux-amd64.tar.gz"
      sha256 "38f1bfdfe85c4d97896af1d809bf9ff75013fa5e08af03675a5b180d5d7650ae"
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
