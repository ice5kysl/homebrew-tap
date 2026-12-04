class HrunBot < Formula
  desc "Feishu WebSocket remote control & collaboration companion bot for HRun"
  homepage "https://ice5kysl.github.io/hrun/#bot"
  version "0.3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-arm64.tar.gz"
      sha256 "988c40920b6142c46451f4a5f5bd74561debabc5d63d1d3b975d2874bd4e35b8"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-darwin-amd64.tar.gz"
      sha256 "a84ae427cae21b330c242b53dd10d9e453b6c12a08608c051fe35727ea5ed733"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-arm64.tar.gz"
      sha256 "3bf73d86b5f3212c23a20025d5a8f02ad86033375b82b284fd6b8c82122e037c"
    else
      url "https://github.com/ice5kysl/homebrew-tap/releases/download/hrun-bot-v#{version}/hrun-bot-linux-amd64.tar.gz"
      sha256 "9d2bb8a76cebc22c98ce9c68161a00027d70236f8c48c769f2bc2eafb2d75443"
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
        3. Check environment: hrun-bot doctor
        4. Run: hrun-bot -config ~/.hrun/bot.yaml
    EOS
  end

  test do
    assert_match "hrun-bot v#{version}", shell_output("#{bin}/hrun-bot -version")
  end
end
