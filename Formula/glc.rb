class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.19.4/glc-0.19.4-darwin-aarch64.tar.gz"
  version "0.19.4"
  sha256 "4e11676d22cc7bf541ce64199a4b82c395c790b2b9b8e22b7bc6d409b39f9b2c"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
