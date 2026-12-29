class Unirun < Formula
  desc "Cross-platform command execution normalization for AI agents"
  homepage "https://github.com/LosEcher/delivery-guard"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/unirun-macos-aarch64"
      sha256 "b3bc8cfab7deaa18054ea55117c1e683aa9c612f988770ad5c6422c5443051e2"
    end
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/unirun-macos-x86_64"
      sha256 "398ab3ba9790cc24ab2a486569190adbf0efb8abfc0ee89376f1ab7792784dd4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/unirun-linux-x86_64"
      sha256 "676a5aaee49882ce0d0e780ca0281b1aba88b8197c3feb36df3e86c75e8b1403"
    end
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/unirun-linux-aarch64"
      sha256 "783f8ca01973c0fff3439dc8406b11821dda73c90cfe7a98f55f19379642142b"
    end
  end

  def install
    bin.install Dir["*"].first => "unirun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unirun --version")
  end
end
