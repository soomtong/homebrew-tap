class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.21.0/glc-0.21.0-darwin-aarch64.tar.gz"
  version "0.21.0"
  sha256 "b34dc7c9be2d6a06ff600a4c78852e99cf9e533137a4d0134f7514156b09c6fa"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
