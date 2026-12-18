class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.38.0/nutria-v0.38.0-darwin-arm64.tar.gz"
      sha256 "7bf5322f01e904c474aca901bce73c1efe19ccac36746193cfc4f6e1e926e0f0"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.38.0/nutria-v0.38.0-darwin-amd64.tar.gz"
      sha256 "4692bc74566abad4a71da8fa72a62490a748bb27ff0cd763f862409b9fb1d244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.38.0/nutria-v0.38.0-linux-arm64.tar.gz"
      sha256 "18b44d2fd919c76f0bdd34fe2152beb2af766c12621d4edeef0ad249f555844e"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.38.0/nutria-v0.38.0-linux-amd64.tar.gz"
      sha256 "741ca22a735d255a8687d053761b7de9e2f2b5db957f2b18c8e860b40ad7b853"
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
