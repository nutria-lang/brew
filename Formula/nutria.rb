class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.40.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.0/nutria-v0.40.0-darwin-arm64.tar.gz"
      sha256 "f960fb64fde8198ca1ba0be4c6ac530ce5c425141a74466ccb28f02e9ed960b2"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.0/nutria-v0.40.0-darwin-amd64.tar.gz"
      sha256 "882e64d0922f63f52563ef45929bc045292ba9915f523ef5982d4a6b53e72857"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.0/nutria-v0.40.0-linux-arm64.tar.gz"
      sha256 "f185bd5eb572e2460ab314b2232e0489d92ee8f1b8a87dd3c201c9abae21dbe3"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.0/nutria-v0.40.0-linux-amd64.tar.gz"
      sha256 "080e70528d5a3441b52e8f12931e7e14d525fea12b2d8107d7fd343998b6dbb2"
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
