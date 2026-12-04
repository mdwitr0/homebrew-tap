class Kb < Formula
  desc "Git-native specification verification and drift detection for AI coding agents"
  homepage "https://github.com/mdwitr0/kb"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.0/kb_0.4.0_darwin_arm64.tar.gz"
      sha256 "a03be249ca7b39c90063f825112426a938fa29fa67d691cd90420dd79644ba3e"
    else
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.0/kb_0.4.0_darwin_amd64.tar.gz"
      sha256 "c0debd2e4c8de17dd7f401aeec472682dca635bcd07d442fe28608fc0d948b03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.0/kb_0.4.0_linux_arm64.tar.gz"
      sha256 "945c7a0553e12769d70f82d1599ded46bee9ae37742f84795cac91df02a19a8c"
    else
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.0/kb_0.4.0_linux_amd64.tar.gz"
      sha256 "e6e4781572a8654935d2b8720dad2332a3b8a134d753bdb4b0873f043d2b027a"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb version")
  end
end
