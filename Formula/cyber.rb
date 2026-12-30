class Cyber < Formula
  desc "Fast and concurrent scripting language"
  homepage "https://github.com/soomtong/cyber"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/soomtong/cyber/releases/download/0.5.18/cyber-macos-arm64.tar.gz"
      sha256 "e7e4b45b431811e8039924abfe582eb25c5359392bed47ada3a495682c813e3c"
    end
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.18/cyber-macos-x64.tar.gz"
      sha256 "5b1dfbb431f224d27857fe5d22b6673b91ff7bec9f1f3ba742e8e5e0bb3c8719"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.18/cyber-linux-x64.tar.gz"
      sha256 "1d574a2341a3ee49488b922b4d42eda67f5aa206567b3605fe382096c89ed8de"
    end
  end

  def install
    bin.install "cyber", "cyber-lsp"
  end

  def caveats
    <<~EOS
      For a coding agent, write the Cyber skill into its skills directory:
        cyber doc --skill ~/.claude/skills
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyber --version")
    (testpath/"hello.cy").write("print('hello')\n")
    assert_equal "hello\n", shell_output("#{bin}/cyber hello.cy")
  end
end
