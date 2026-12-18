class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.39.0/nutria-v0.39.0-darwin-arm64.tar.gz"
      sha256 "23e0fd3ef093f3be9afcdf7f75bd0071ccf8b10b2595275c8d002b195da3d8e2"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.39.0/nutria-v0.39.0-darwin-amd64.tar.gz"
      sha256 "82ceb3da4cc7bc889e29a9bab8501bde2e3f2c34173691bf0603984fdf0a389c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.39.0/nutria-v0.39.0-linux-arm64.tar.gz"
      sha256 "22435f004af689d4851ce4fd2af37df2a97f5bb96600fc735c57667dbabae334"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.39.0/nutria-v0.39.0-linux-amd64.tar.gz"
      sha256 "d5072a9612d08708ebd4ae56fa1bd24545c71ac7cf70e430e0da78ac1428ed99"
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
