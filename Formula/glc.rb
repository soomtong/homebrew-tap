class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.20.0/glc-0.20.0-darwin-aarch64.tar.gz"
  version "0.20.0"
  sha256 "7fdd0b935059176ccfd4a6c57b50bf2f2eced68d3767feb095cf3003e7de868b"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
