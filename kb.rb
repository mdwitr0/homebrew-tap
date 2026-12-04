# typed: false
# frozen_string_literal: true

class Kb < Formula
  desc "Zero-DB, git-anchored project memory for AI coding agents"
  homepage "https://github.com/mdwitr0/kb"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/mdwitr0/kb/releases/download/v0.3.0/kb_0.3.0_darwin_amd64.tar.gz"
      sha256 "e61f06735e244eb0340e1206a700a5ec57e9d5f0f07f9b58e62dca74016acd37"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.3.0/kb_0.3.0_darwin_arm64.tar.gz"
      sha256 "0bf75d26e087db9210ea92e3706562831b27c6c89509ccb68d004328835cdcfd"

      def install
        bin.install "kb"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.3.0/kb_0.3.0_linux_amd64.tar.gz"
      sha256 "1004cf2935ebdb21e6df9958cb78e9de90a8cd8b082662f98a9b420f22cec0be"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.3.0/kb_0.3.0_linux_arm64.tar.gz"
      sha256 "cbcc344a4280b06e75f47cd595f210aa7d4eab7df4eb18997649a408759a472a"

      def install
        bin.install "kb"
      end
    end
  end

  test do
    system "#{bin}/kb", "--version"
  end
end
