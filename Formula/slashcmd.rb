class Slashcmd < Formula
  desc "Natural language to shell commands"
  homepage "https://slashcmd.lgandecki.net"
  license "MIT"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lgandecki/slashcmd/releases/download/v#{version}/slashcmd-darwin-arm64"
      sha256 "7911c1d1fd8b985056e30c6c964f688f02ffaadb37cf7d24e14df9d1d374d13b"
    else
      url "https://github.com/lgandecki/slashcmd/releases/download/v#{version}/slashcmd-darwin-x64"
      sha256 "16b21973cf769a587ff1f6471ea2cd81dda04a003a493f3ca684143b0341915b"
    end
  end

  on_linux do
    url "https://github.com/lgandecki/slashcmd/releases/download/v#{version}/slashcmd-linux-x64"
    sha256 "7b0f36ba494c2124fa6e56ce09d49b9b691c7eb7d853d7a08ee76f534d0a4fd0"
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "slashcmd-darwin-arm64" : "slashcmd-darwin-x64"
    else
      "slashcmd-linux-x64"
    end
    bin.install binary_name => "slashcmd"
  end

  def caveats
    <<~EOS
      To use the /cmd shortcut, add to your ~/.zshrc:
        /cmd() { slashcmd "$@"; }

      Get started:
        slashcmd login
        slashcmd find large files
    EOS
  end

  test do
    assert_match "slashcmd", shell_output("#{bin}/slashcmd --help", 1)
  end
end
