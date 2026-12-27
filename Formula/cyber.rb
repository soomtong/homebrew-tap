class Cyber < Formula
  desc "Fast and concurrent scripting language"
  homepage "https://github.com/soomtong/cyber"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/soomtong/cyber/releases/download/0.5.17/cyber-macos-arm64.tar.gz"
      sha256 "d285c8d08ba060b8b793f600f288615f892ea64481f5155063b8ac1325f6abb5"
    end
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.17/cyber-macos-x64.tar.gz"
      sha256 "f978e8c6012e83d760b3da300de2f09a631dcc725ceee5dc3327ff4e264865c2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.17/cyber-linux-x64.tar.gz"
      sha256 "a3e4b1901b5922de7b88ceb5f083d4ba8bf5f710fd4b475a20785ebec2dd461b"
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
