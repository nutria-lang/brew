class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.40.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.1/nutria-v0.40.1-darwin-arm64.tar.gz"
      sha256 "3664229894ac8a5edafb2f7a64952a1968cb26f9d00b30c8b465d278b768bfc2"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.1/nutria-v0.40.1-darwin-amd64.tar.gz"
      sha256 "25e3cfacdd967a97829fed30622f3f05ab89e95f039096a44c28f924f639d8d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.1/nutria-v0.40.1-linux-arm64.tar.gz"
      sha256 "6372f121598668da8a2c90cdc7984fb76b3acaf37203a42ba2252dd3523fa8ff"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.40.1/nutria-v0.40.1-linux-amd64.tar.gz"
      sha256 "0915b27a4ca159e557d0e5e5090523f179f5962cadba9e03493323f996f905a7"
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
