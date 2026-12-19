class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.41.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.41.0/nutria-v0.41.0-darwin-arm64.tar.gz"
      sha256 "e9b7e77fabbd35dfecfc5b9d2c239ed9be1332ee3a3543d6a5db77b422d99082"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.41.0/nutria-v0.41.0-darwin-amd64.tar.gz"
      sha256 "5adf49b97e248a85d2b5f5fd05f0d3cd65a1af9b4485aaeff77ffa8a6b30704d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.41.0/nutria-v0.41.0-linux-arm64.tar.gz"
      sha256 "e29a26b1d74e949882dddd633a30eaa00b9c6c023a94ff25333140dec10a83b8"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.41.0/nutria-v0.41.0-linux-amd64.tar.gz"
      sha256 "0f2d138c1d9bd7b384e8da7ab0e390f915b7c30457ea374585be436e02862821"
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
