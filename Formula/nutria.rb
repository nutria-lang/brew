class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.51.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.51.0/nutria-v0.51.0-darwin-arm64.tar.gz"
      sha256 "d71c705e4a5431ce7fc904a3c09ebf1e01763d56827206170ce34b44da98ca24"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.51.0/nutria-v0.51.0-darwin-amd64.tar.gz"
      sha256 "9267baa186c7d0cc84fe947f98399488280791d949e07b62df228e80404853c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.51.0/nutria-v0.51.0-linux-arm64.tar.gz"
      sha256 "a4ead8642ddcb3e2f96e73216ef4d903132e0e81607474d0ad45a7d4a8e69d68"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.51.0/nutria-v0.51.0-linux-amd64.tar.gz"
      sha256 "0529e007227f6713161dc894ad821720473f444a273706452d7e0912f83b8e44"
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
