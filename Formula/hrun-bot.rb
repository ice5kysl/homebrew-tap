class HrunBot < Formula
  desc "Feishu WebSocket remote control & collaboration companion bot for HRun"
  homepage "https://github.com/ice5kysl/homebrew-tap"
  version "0.2.8"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-arm64.tar.gz"
      sha256 "65baf3a69094f19442218800d25a1e464692afa38ad838f39f44cf02e9e250cf"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-amd64.tar.gz"
      sha256 "0cba5458de10c2bb7bf9dbc1053863b72c50be98f2d102f2a8a6767391e57c5a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-arm64.tar.gz"
      sha256 "abb6c420f0e253a0f78072d73b178c509efb9a0f3207a84159c888e9e3971680"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-amd64.tar.gz"
      sha256 "b0c448b41a3c8084f923a226949e29dbe6c84c33175e8e4aa7a1e2f6257a128b"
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
