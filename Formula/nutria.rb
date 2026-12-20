class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.43.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.43.0/nutria-v0.43.0-darwin-arm64.tar.gz"
      sha256 "455d1a03f2aec8289f5b2df7ca3eaa26f860bd489c7badee634603be0e7ed5dd"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.43.0/nutria-v0.43.0-darwin-amd64.tar.gz"
      sha256 "e65f9139c77a5a1d9e80fd8ae2f455b814523556ff7314f7af59b6ac432a88bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.43.0/nutria-v0.43.0-linux-arm64.tar.gz"
      sha256 "444358183d2ba11f160463fce477fefa3105200ec230e002e3a33bf09120c788"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.43.0/nutria-v0.43.0-linux-amd64.tar.gz"
      sha256 "3bc7b2b4a3371bc0ae1fd860ffbd7dea678dd666a09c385859d1e4b0932f34e5"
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
