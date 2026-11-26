class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.19.5/glc-0.19.5-darwin-aarch64.tar.gz"
  version "0.19.5"
  sha256 "cde037a68a7fbd3fd4d4486369e4b528f4b5d808dbf09e34e9f71c7f7c67a78a"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
