class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.8.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.0/cci_0.8.0_darwin_arm64.tar.gz"
      sha256 "f44cb5dd694dbbf1f428cc40aaec71ef0310e6a7a6a83767d938984468e13105"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.0/cci_0.8.0_darwin_amd64.tar.gz"
      sha256 "b914f8992e50b9a4b0ae51d1b3a4e0eea8ce3f5e68ce946f19390b7974585001"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
