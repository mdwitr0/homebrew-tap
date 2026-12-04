# typed: false
# frozen_string_literal: true

class Kb < Formula
  desc "Zero-DB, git-anchored project memory for AI coding agents"
  homepage "https://github.com/mdwitr0/kb"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/mdwitr0/kb/releases/download/v0.1.0/kb_0.1.0_darwin_amd64.tar.gz"
      sha256 "c0bbd671527f80e64c9852281ee9e77c410e10e8d0f49303b0ecf6ca1f905b0f"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.1.0/kb_0.1.0_darwin_arm64.tar.gz"
      sha256 "b718c14d0835784c331f1ee295c4e4392793b346ce52fe21b5fc69a2f77a8655"

      def install
        bin.install "kb"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.1.0/kb_0.1.0_linux_amd64.tar.gz"
      sha256 "7ef5786938ad725f0f30d1ea2b1c908a8e50aec4b3e21a75371fad9c14a1674d"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.1.0/kb_0.1.0_linux_arm64.tar.gz"
      sha256 "8202285aff8aaf66ec11a35fdaee91bc24100e81abe45a1b9b160c7b0ddc1894"

      def install
        bin.install "kb"
      end
    end
  end

  test do
    system "#{bin}/kb", "--version"
  end
end
