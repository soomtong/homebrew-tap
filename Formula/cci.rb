class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.8.3"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.3/cci_0.8.3_darwin_arm64.tar.gz"
      sha256 "2ff51c856a07fb4fc9ffa8869c4a6c42fc267f6a02aa68c7093b06af3f8a009a"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.8.3/cci_0.8.3_darwin_amd64.tar.gz"
      sha256 "d725a4e256f5d48656ea5c19ad9b5617de9253c190bdedfcd784d5c26c751661"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
