class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.45.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.45.0/nutria-v0.45.0-darwin-arm64.tar.gz"
      sha256 "f149c7c460b545b12cf3a07ef4c1ebf615a02b67afad5b24a33c85bf2282797f"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.45.0/nutria-v0.45.0-darwin-amd64.tar.gz"
      sha256 "847b9cb9c254d8873e34f8fab7f12dc04e93ab026dba44f1fbc6db5c09e343b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.45.0/nutria-v0.45.0-linux-arm64.tar.gz"
      sha256 "e601c2c286c4c9022d1c1f5635481f2072376a69df09bf392847a2939fdad494"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.45.0/nutria-v0.45.0-linux-amd64.tar.gz"
      sha256 "c652c60638f5e67a8b4317f8a5bf84f2a35697de651b2fd93e317d375a14ec57"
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
