class HrunBot < Formula
  desc "Feishu WebSocket remote control & collaboration companion bot for HRun"
  homepage "https://github.com/ice5kysl/homebrew-tap"
  version "0.2.7"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-arm64.tar.gz"
      sha256 "5bd48609104302eb7df3eaea0cd7782eaa3da18dc45e490cafdbf96a21caf246"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-amd64.tar.gz"
      sha256 "a5d68c0e61182dfe6d527caa35451fd2ab50c3833fafed3be443c3ef52ce4f09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-arm64.tar.gz"
      sha256 "2bda82da47fddf14ac7284aa90eae214f3624c63ee7d90b4fa1608c99b660dd0"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-amd64.tar.gz"
      sha256 "0c447d21c2e6255df237e762a54236d838b6eb763701ef1706f3500b3d6de487"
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
