class Kb < Formula
  desc "Git-native specification verification and drift detection for AI coding agents"
  homepage "https://github.com/mdwitr0/kb"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.1/kb_0.4.1_darwin_arm64.tar.gz"
      sha256 "40acd7a596ec5022380ad32efd36f0aa99bd43533aeb8090c44fcf5471b53be6"
    else
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.1/kb_0.4.1_darwin_amd64.tar.gz"
      sha256 "c2c0e23e6a4a6de543e6117bbb9315ced8d1066800953cc55525be472c70c749"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.1/kb_0.4.1_linux_arm64.tar.gz"
      sha256 "58c361aed3f5042b9dd43711bb16d1bc27492406147dbff14b63463f9a2143ac"
    else
      url "https://github.com/mdwitr0/kb/releases/download/v0.4.1/kb_0.4.1_linux_amd64.tar.gz"
      sha256 "8c63964c43709d5177460a78c10d491fc73131d64281a07521fa38b583fc9d28"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb version")
  end
end
