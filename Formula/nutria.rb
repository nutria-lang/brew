class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.49.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.49.0/nutria-v0.49.0-darwin-arm64.tar.gz"
      sha256 "d90374a446e073a193a59a4eb5395a11c15f31bc2336d9de01428520216254ea"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.49.0/nutria-v0.49.0-darwin-amd64.tar.gz"
      sha256 "f9be0ccf2dc55303722ab8db1096427f1106d65e898e90aaa555b583e493d5a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.49.0/nutria-v0.49.0-linux-arm64.tar.gz"
      sha256 "661fca4431a6e1eb6cdeb2d7ad8903bb4171734d8714845a5ddd6a0705c84310"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.49.0/nutria-v0.49.0-linux-amd64.tar.gz"
      sha256 "6c2cfb50741aed5294c0d282d98e1b9669666194a3c1611eb221060b7fb46cdd"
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
