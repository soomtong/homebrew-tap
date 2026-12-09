class Glc < Formula
  desc "Git history file viewer - TUI for exploring files from git history"
  homepage "https://github.com/soomtong/gluck"
  url "https://github.com/soomtong/gluck/releases/download/v0.21.2/glc-0.21.2-darwin-aarch64.tar.gz"
  version "0.21.2"
  sha256 "3cb2fd24ee35b3f6e672e6253ab2ab50ded318de840afa7a855f97edc52d7aea"
  license "MIT"

  def install
    bin.install "glc"
  end

  test do
    system "#{bin}/glc", "--help"
  end
end
