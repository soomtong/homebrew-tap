class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.21.1/glc-0.21.1-darwin-aarch64.tar.gz"
  version "0.21.1"
  sha256 "2da956a447e351df141e4be887f8e3c3134334624081bfd6bd9f09fb1c0df30f"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
