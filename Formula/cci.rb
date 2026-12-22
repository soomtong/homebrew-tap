class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.9.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.0/cci_0.9.0_darwin_arm64.tar.gz"
      sha256 "7229f442e987574a0f90361de42c83756fcdaa560cc6d0bd712ff40b7bcb476f"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.0/cci_0.9.0_darwin_amd64.tar.gz"
      sha256 "430b8f192b916833794017e1fb752ca6a86846da44189befbbd3564884467b80"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
