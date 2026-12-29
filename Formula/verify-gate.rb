class VerifyGate < Formula
  desc "Declarative verification manifest executor with strict 0/1/2 exit codes"
  homepage "https://github.com/LosEcher/delivery-guard"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/verify-gate-macos-aarch64"
      sha256 "10cc56620c0821085c4c389c5a7450d97eaa2ef146ecce93991c0d9c86214491"
    end
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/verify-gate-macos-x86_64"
      sha256 "48e477566040dca9bcedc240aec6a1a9cfcb35e090ce9f492cd1d25e100a0abf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/verify-gate-linux-x86_64"
      sha256 "d884aaf7217cbbd3a9c3ed364f19d156f5bb48ad5c8dc4386204f56f44081e42"
    end
    on_arm do
      url "https://github.com/LosEcher/delivery-guard/releases/download/v0.1.1/verify-gate-linux-aarch64"
      sha256 "b8423e04ada2074fc4e2b592df1be511664e105cc4016db0da6ea8b24aaf09b4"
    end
  end

  def install
    bin.install Dir["*"].first => "verify-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verify-gate --version")
  end
end
