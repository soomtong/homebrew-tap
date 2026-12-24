class Cyber < Formula
  desc "Fast and concurrent scripting language"
  homepage "https://github.com/soomtong/cyber"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/soomtong/cyber/releases/download/0.5.16/cyber-macos-arm64.tar.gz"
      sha256 "5311520f6e9f841e2d38b169410eff42eebc78ddcc5f9acc227282b390b68dfb"
    end
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.16/cyber-macos-x64.tar.gz"
      sha256 "77b763c4b8285c9ae0b33821a2197d46a9c8c39f984f8cbbabcde46de748400c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/soomtong/cyber/releases/download/0.5.16/cyber-linux-x64.tar.gz"
      sha256 "0c7ff6724373cf2556fe903cd769c1d333eacc9928139f8c8ad326659d304246"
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
