class Fmtguard < Formula
  desc "Scoped, gated Rust formatting for AI agents"
  homepage "https://github.com/LosEcher/delivery-guard"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/fmtguard-macos-aarch64"
      sha256 "f670330aa69e61e1ea7a6f5fbdb7edfdf2043e220739bee4b8fa421814fe159b"
    end
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/fmtguard-macos-x86_64"
      sha256 "32cb5643b8583179e9b9246a27bab1df91d78a9100046833d9e7cebdc94aab46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/fmtguard-linux-x86_64"
      sha256 "1ca624f2bb1b68a88c13f2c7e574f2095487b56b1b3d6225fe5d4788d85d647e"
    end
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/fmtguard-linux-aarch64"
      sha256 "c2fc50c92ec4b2042b9eb660ec1cb207dfece6f7c0b67f6c84e140886a640425"
    end
  end

  def install
    bin.install Dir["*"].first => "fmtguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fmtguard --version")
  end
end
