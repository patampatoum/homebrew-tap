# homebrew-tap

Homebrew tap for CryptoBot Pro, a desktop BTC/USDC spot grid trading bot for Apple Silicon and Intel Macs on macOS 12 Monterey or later. Every feature is free for 90 days, then a paid subscription is required.

## Install

    brew install --cask patampatoum/tap/cryptobot-pro
    xattr -dr com.apple.quarantine "/Applications/CryptoBot Pro.app"

The app is not signed or notarized. Homebrew quarantines the download, and the quarantine flag stops the trading engine inside the app: the window opens but Start does nothing. Run the xattr line after every install and every upgrade.

If macOS still blocks the launch, click Done (not Move to Trash), then open System Settings > Privacy & Security, scroll down to Security and click Open Anyway. On macOS 15 and later, right-click > Open no longer works.

Already installed from the dmg? Add `--force` to the install command. Your settings in ~/Library/Application Support/cryptobot-pro are kept.

## Upgrade

The cask is updated after each release. The update banner in the app links to the [release notes](https://github.com/patampatoum/cryptobot-pro-releases/releases/latest) on GitHub. Read them, but upgrade with brew, not the dmg.

Before you upgrade, click Pause on the Plan page, wait for running tasks to end (3 hours at most), then click Stop Scheduler. Quit the app (Cmd-Q) and run:

    brew update && brew upgrade --cask patampatoum/tap/cryptobot-pro
    xattr -dr com.apple.quarantine "/Applications/CryptoBot Pro.app"

Open the app. On the Plan page, click Start Scheduler, then Resume. If the scheduler kept running during the upgrade, restart it instead: Pause, wait, Stop Scheduler, Start Scheduler, Resume.

3.0.9 encrypts the keys in `bot.conf`, the config file in the data folder, at its first start. If you connected Hyperliquid with your wallet's own private key, keep a copy of that key somewhere safe before you upgrade: a backup of the folder no longer saves it.

If you still run 3.0.7 with Hyperliquid, click Pause now and read the [3.0.8 release notes](https://github.com/patampatoum/cryptobot-pro-releases/releases/tag/v3.0.8) before you upgrade: 3.0.7 trades the wrong pair there.

## Security

The app runs on your Mac and talks to your exchanges directly. No CryptoBot Pro server receives your keys. Since 3.0.9, the exchange keys, wallet keys and Telegram bot token in ~/Library/Application Support/cryptobot-pro/bot.conf are encrypted with AES-256-GCM, and the 256-bit key is in your Keychain (item "cryptobot-pro"). Someone who gets a copy of that file cannot read the keys encrypted in it. A program that already runs under your account still can, because it can ask the Keychain as the app does. On a new Mac, type the keys again on the Configuration page.

The cask pins the SHA-256 of each disk image, and brew checks it before it installs. More detail: https://gribbot-btc-usdc.netlify.app/security.html

## Uninstall

    brew uninstall --cask cryptobot-pro

`brew uninstall --zap` also moves ~/Library/Application Support/cryptobot-pro to the Trash. That folder holds your settings, your encrypted keys and the database that tracks open orders. Stop the plan and cancel open BUY orders first. The encryption key stays in your Keychain, as the item "cryptobot-pro". You can delete it in Keychain Access once you no longer need that folder: without it, nothing can read the encrypted keys there.

Website: https://gribbot-btc-usdc.netlify.app
Releases: https://github.com/patampatoum/cryptobot-pro-releases
