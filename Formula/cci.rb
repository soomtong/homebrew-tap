class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.8.2"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.2/cci_0.8.2_darwin_arm64.tar.gz"
      sha256 "703bb0854b4d015bda9dbd0af935efb2d1e1b2ad92cce35b09960e08a97cf8e8"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.2/cci_0.8.2_darwin_amd64.tar.gz"
      sha256 "35185e927f0c6fafbcf6c831d5ccb1babe57e21d31332683bb1942788b843339"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
