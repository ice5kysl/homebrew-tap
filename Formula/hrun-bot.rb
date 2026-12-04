class HrunBot < Formula
  desc "Feishu WebSocket remote control & collaboration companion bot for HRun"
  homepage "https://github.com/ice5kysl/homebrew-tap"
  version "0.2.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-arm64.tar.gz"
      sha256 "893edf43c344ea3406138223ee44cc104f94f456b4254f1ca058a9508d137b86"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-amd64.tar.gz"
      sha256 "ebc022da626063c44d437cde8001c1701e31f365c62bd981531ae4e24032e9e2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-arm64.tar.gz"
      sha256 "a5259e346bc547f1a17e1f2bee768f2d24e91468770cc01fe3ac9eabe4cf2655"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-amd64.tar.gz"
      sha256 "9f8b35b95cc82d4a44710fb3e96b4050bcdc451f12879727d91f03f017d207e7"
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
