# typed: false
# frozen_string_literal: true

class Kb < Formula
  desc "Zero-DB, git-anchored project memory for AI coding agents"
  homepage "https://github.com/mdwitr0/kb"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/mdwitr0/kb/releases/download/v0.2.0/kb_0.2.0_darwin_amd64.tar.gz"
      sha256 "71ca76272f43f808adf81c72736024f452e9d83bb5fba8c99031c28fd716f63d"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/mdwitr0/kb/releases/download/v0.2.0/kb_0.2.0_darwin_arm64.tar.gz"
      sha256 "cad1beb60d26e6bf80214ec1e45b501013b2380ac6a202c00675b0ba2d1acffe"

      def install
        bin.install "kb"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.2.0/kb_0.2.0_linux_amd64.tar.gz"
      sha256 "93a3164b8ed085d8b3023e55d5efa5e72d3fcfe1e6a4fb761b6bf247445f6bef"

      def install
        bin.install "kb"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/mdwitr0/kb/releases/download/v0.2.0/kb_0.2.0_linux_arm64.tar.gz"
      sha256 "c8248cdeb5f75606bab580fec915a20482ccab1a4f420cffa1407fb6c417d968"

      def install
        bin.install "kb"
      end
    end
  end

  test do
    system "#{bin}/kb", "--version"
  end
end
