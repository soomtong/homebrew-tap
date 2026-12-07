class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.8.1"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.1/cci_0.8.1_darwin_arm64.tar.gz"
      sha256 "a2c3782111dfb4a207ea301c4d1a3cf696f7d81d1dadfc47229949a834f5c822"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.1/cci_0.8.1_darwin_amd64.tar.gz"
      sha256 "2ff811d3bb5530cf31738d93de77334a6768ce25e500d12ed8612d690db39a15"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
