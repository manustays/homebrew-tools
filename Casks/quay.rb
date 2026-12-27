cask "quay" do
  version "0.21.0"
  sha256 "76d987c136abf4d7861b1eb9317f46ce1cd8d68e77e2b418ccd5ddf799fefd8c"

  url "https://github.com/manustays/quay/releases/download/v#{version}/Quay_#{version}_universal.dmg"
  name "Quay"
  desc "Menubar launcher for CLI coding agents"
  homepage "https://github.com/manustays/quay"

  livecheck do
    url :url
    strategy :github_latest
  end

  # in-app tauri updater handles upgrades; keep brew from fighting it
  auto_updates true
  # binary's Mach-O target is 10.13 (x86_64) / 11.0 (arm64); Homebrew rejects
  # versions that old (:catalina and below are disabled), so set no version floor.
  depends_on macos: :any

  app "Quay.app"

  # unsigned build: strip Gatekeeper quarantine so it opens on first launch
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Quay.app"]
  end

  zap trash: [
    "~/Library/Application Support/am.abhi.quay",
    "~/Library/Preferences/am.abhi.quay.plist",
    "~/Library/Saved Application State/am.abhi.quay.savedState",
  ]
end
