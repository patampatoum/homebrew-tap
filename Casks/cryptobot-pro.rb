cask "cryptobot-pro" do
  version "3.0.9"

  on_arm do
    sha256 "a5d6f0f0c3b43429997cf5bb9b48a2167319284f3b4544d8f3141b6c2e6f23e8"

    url "https://github.com/patampatoum/cryptobot-pro-releases/releases/download/v#{version}/CryptoBot-Pro-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "851613a631bc82dcb738f2938d0eef5e9413a79f5d556435e5f493c48197e015"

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
    them, but upgrade with brew, not the dmg. Before you upgrade, click Pause
    on the Plan page, wait for running tasks to end, then click Stop Scheduler.
    Quit the app (Cmd-Q) and run:
      brew update && brew upgrade --cask patampatoum/tap/cryptobot-pro
      xattr -dr com.apple.quarantine "/Applications/CryptoBot Pro.app"
    Open the app. On the Plan page, click Start Scheduler, then Resume.
    If the scheduler kept running during the upgrade, restart it instead:
    Pause, wait, Stop Scheduler, Start Scheduler, Resume.

    Your settings, your keys and the database that tracks open orders are in
    ~/Library/Application Support/cryptobot-pro. Since 3.0.9 the keys in its
    config file, bot.conf, are encrypted with a key stored in your Keychain
    (item "cryptobot-pro"), so a copy of that file is not enough to read them.
    If you connected Hyperliquid with your wallet's own private key, keep your
    own copy of that key.

    brew uninstall --zap moves that folder to the Trash and leaves the Keychain
    item in place. Stop the plan and cancel open BUY orders first.

    Every feature is free for 90 days, then a paid subscription is required.
  EOS
end
