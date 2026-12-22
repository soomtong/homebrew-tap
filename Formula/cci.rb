class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.9.1"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.1/cci_0.9.1_darwin_arm64.tar.gz"
      sha256 "ead78287618bb8d980da721d35b64f6c8d9ad188c5c06bbd321a51b35350671a"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.1/cci_0.9.1_darwin_amd64.tar.gz"
      sha256 "f92af4bd164d1cc7350ac258a7f29753b7586c99c94bf2e07bac97c34a7a7861"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
