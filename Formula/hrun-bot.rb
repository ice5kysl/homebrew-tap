class HrunBot < Formula
  desc "Feishu WebSocket remote control & collaboration companion bot for HRun"
  homepage "https://github.com/ice5kysl/homebrew-tap"
  version "0.2.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-arm64.tar.gz"
      sha256 "d3bd7fe2bcf60decb14bfbb7a8426c82abe2bcefcb95030548f9f7f1458d00f2"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-amd64.tar.gz"
      sha256 "f02494bc01f4e4f9141a0e63ab3df32da4b5d8e68db935b2e093c2d27924260f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-arm64.tar.gz"
      sha256 "cd1eaa119c7c6ae3a56112ed4fff1fd65eb2989ea666649b2c7278f101e48404"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-amd64.tar.gz"
      sha256 "33d2a1aa3749492466b687db7ebe8d24b259bd4ac9e7a92368c5054188c76d16"
    end
  end

  def install
    bin.install "hrun-bot"
  end

  def caveats
    <<~EOS
      Quick start:
        1. Ensure HRun Web is running locally: hrun web --no-browser
        2. Create ~/.hrun/bot.yaml (chmod 600) with your Feishu app_id & app_secret
        3. Run: hrun-bot -config ~/.hrun/bot.yaml
    EOS
  end

  test do
    assert_match "hrun-bot v#{version}", shell_output("#{bin}/hrun-bot -version")
  end
end
