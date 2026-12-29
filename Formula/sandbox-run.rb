class SandboxRun < Formula
  desc "Isolated verification execution in a git worktree or jj workspace"
  homepage "https://github.com/LosEcher/delivery-guard"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/sandbox-run-macos-aarch64"
      sha256 "bb3b02143bf53fd730dfeae569279fbf8bb9d6f7065bd101ad69b344a4d642d1"
    end
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/sandbox-run-macos-x86_64"
      sha256 "20a0e5d0a752fc4704f5b33d245e0407c44e9f5a673f47d85a8cab72e0b30236"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/sandbox-run-linux-x86_64"
      sha256 "80d9d4f4a7fde2a0ee35dbbc87a10ef571d6254df4f196f13ff84e5bb8546823"
    end
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/sandbox-run-linux-aarch64"
      sha256 "c5efe52975d3244b60d16e48b6fe8db8aa90468f2a4379b01c86273c7a4bb8dc"
    end
  end

  def install
    bin.install Dir["*"].first => "sandbox-run"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sandbox-run --version")
  end
end
