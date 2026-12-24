class Cci < Formula
  desc "Claude Code 대화 복기용 TUI (Claude Code Inspector)"
  homepage "https://github.com/soomtong/claude-code-history-viewer"
  version "0.9.2"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.2/cci_0.9.2_darwin_arm64.tar.gz"
      sha256 "8c328fc0ef098040383fd18e829d9acc35c11b1a1ec54eb3e92d0df6a3d8c5ca"
    end
    on_intel do
      url "https://github.com/soomtong/claude-code-history-viewer/releases/download/v0.9.2/cci_0.9.2_darwin_amd64.tar.gz"
      sha256 "0d030eefb520bf6cfb2e5d2774797a7bb022ee651a7ce10423641fbda6049cfd"
    end
  end

  def install
    bin.install "cci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cci --version")
  end
end
