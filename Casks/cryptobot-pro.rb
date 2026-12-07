cask "cryptobot-pro" do
  version "3.0.8"

  on_arm do
    sha256 "e40eee3bc3899a60142f180e6b0d0fe806d83505c4470ce5f6be8b6c52c991a0"

    url "https://github.com/patampatoum/cryptobot-pro-releases/releases/download/v#{version}/CryptoBot-Pro-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "284b2987506f63a50d3e645434d063b5cb4c9412e68555d3ff91ce7df02e370c"

    url "https://github.com/patampatoum/cryptobot-pro-releases/releases/download/v#{version}/CryptoBot-Pro-#{version}.dmg"
  end

  name "CryptoBot Pro"
  desc "BTC/USDC spot grid trading bot with a local engine"
  homepage "https://gribbot-btc-usdc.netlify.app/"

  depends_on macos: :monterey

  app "CryptoBot Pro.app"

  zap trash: [
    "~/Library/Application Support/cryptobot-pro",
    "~/Library/Preferences/com.cryptobotpro.tradingbot.plist",
    "~/Library/Saved Application State/com.cryptobotpro.tradingbot.savedState",
  ]

  caveats <<~EOS
    CryptoBot Pro is not signed or notarized. Homebrew quarantines the download,
    and the quarantine flag stops the trading engine inside the app: the window
    opens but Start does nothing. After every install and every upgrade, run:
      xattr -dr com.apple.quarantine "/Applications/CryptoBot Pro.app"

    If macOS still blocks the launch, click Done (not Move to Trash), open
    System Settings > Privacy & Security, scroll down to Security, click
    Open Anyway and confirm with Touch ID or your password. On macOS 15 and
    later, right-click > Open no longer works.

    The update banner in the app links to the release notes on GitHub. Read
    them, especially if you use Hyperliquid, but upgrade with brew, not the
    dmg. Before you upgrade, click Pause on the Plan page, wait for running
    tasks to end, then click Stop Scheduler. Quit the app (Cmd-Q) and run:
      brew update && brew upgrade --cask patampatoum/tap/cryptobot-pro
      xattr -dr com.apple.quarantine "/Applications/CryptoBot Pro.app"
    Open the app. On the Plan page, click Start Scheduler, then Resume.
    If the scheduler kept running during the upgrade, restart it instead:
    Pause, wait, Stop Scheduler, Start Scheduler, Resume.

    brew uninstall --zap moves ~/Library/Application Support/cryptobot-pro to the
    Trash. That folder holds your exchange API keys and the database that tracks
    open orders. Stop the plan and cancel open BUY orders first.

    Every feature is free for 90 days, then a paid subscription is required.
  EOS
end
