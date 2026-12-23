class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.48.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.48.0/nutria-v0.48.0-darwin-arm64.tar.gz"
      sha256 "f44e1461a7a213698d20849cff99189cdbaed8be643e9fb5fbc3d6dfc5ab40a0"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.48.0/nutria-v0.48.0-darwin-amd64.tar.gz"
      sha256 "e9c2a35b6c0200b144aee17c4a033fdde5304597e818a16d77926b02c912bb04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.48.0/nutria-v0.48.0-linux-arm64.tar.gz"
      sha256 "9d1912c8d1e8adabfccce17b5b0717078659e3e66189a0ec87c1919703a0de78"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.48.0/nutria-v0.48.0-linux-amd64.tar.gz"
      sha256 "48b28752e08c05be64c04a542620ab40c4a26852eb2a4bb755eb1caa1771ce25"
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
