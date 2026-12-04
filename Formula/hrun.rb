class Hrun < Formula
  desc "Launch AI coding sessions across Local Mac and remote SSH hosts in 1 click"
  homepage "https://ice5kysl.github.io/hrun/"
  version "2.4.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/hrun/releases/download/v#{version}/hrun-darwin-arm64.tar.gz"
      sha256 "89d8737b8030b0426dccfe4e043426a2dcec092b10732420b83a116dbbf1540d"
    else
      url "https://github.com/ice5kysl/hrun/releases/download/v#{version}/hrun-darwin-amd64.tar.gz"
      sha256 "38d63060419a4b26374c6a7c08f5d4f53b522fbc889e16de6cd08cee1b939b59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/hrun/releases/download/v#{version}/hrun-linux-arm64.tar.gz"
      sha256 "cafb0fe172d63e331af56e3556a19e64aa6930a10fbd08d09813acf1289f6ba3"
    else
      url "https://github.com/ice5kysl/hrun/releases/download/v#{version}/hrun-linux-amd64.tar.gz"
      sha256 "b4f9d2bfd3fb69ee7722368b4dfc3d320a63fb60737763d82894c777aabd2062"
    end
  end

  def install
    bin.install "hrun"
  end

  def caveats
    <<~EOS
      Quick start:
        hrun web        # Open the local Web workspace (127.0.0.1)
        hrun --help     # View CLI usage

      Optional Feishu mobile companion (hrun-bot):
        brew install ice5kysl/tap/hrun-bot
        Guide: https://ice5kysl.github.io/hrun/bot-guide.html
    EOS
  end

  test do
    assert_match "hrun v#{version}", shell_output("#{bin}/hrun --version")
  end
end
