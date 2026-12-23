class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.50.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.50.0/nutria-v0.50.0-darwin-arm64.tar.gz"
      sha256 "8735ff58e5cd001dbd304c53a748fc17e3b8f7a711ba1e21ef996230b9237896"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.50.0/nutria-v0.50.0-darwin-amd64.tar.gz"
      sha256 "e75a8d924e8e3145dcb46934f54a1914ea53c3d437ac0cccbfea74c7152579eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.50.0/nutria-v0.50.0-linux-arm64.tar.gz"
      sha256 "0f04b94cb99f03b75e1e49e9d7c470f1f6f868da138833aae2ae21bbf5b41716"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.50.0/nutria-v0.50.0-linux-amd64.tar.gz"
      sha256 "400e274f0a2534115963bce8507e0b3136773f3b061df30af475acd52d919e01"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
