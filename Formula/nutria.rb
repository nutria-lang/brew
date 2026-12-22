class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.47.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.47.0/nutria-v0.47.0-darwin-arm64.tar.gz"
      sha256 "409cd0bb3739ed009cbe9e6387438f229d26514c0490add9b8d53aeca437b20f"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.47.0/nutria-v0.47.0-darwin-amd64.tar.gz"
      sha256 "735c21c73bc54c43d06bbc9bc49dec50864a20b8173dd9167609eca8ac4b52a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.47.0/nutria-v0.47.0-linux-arm64.tar.gz"
      sha256 "1cf65a4f7a24d9dffe2a6e7543bbc46752994f8bec8b410ca226fe8694634bc9"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.47.0/nutria-v0.47.0-linux-amd64.tar.gz"
      sha256 "dce5fa2cd75394da6fc72f8954991918051e22665f484bdbf66ec89c94f71f1e"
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
