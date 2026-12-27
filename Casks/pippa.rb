cask "pippa" do
  version "1.6.0,1152"
  sha256 "027cdcf7bd3b0249dcb9b5b4b9024590bb1815dcefee78c8d08e8024c0000471"

  url "https://github.com/tschnorpfeil/pippa/releases/download/v#{version.csv.first}-#{version.csv.second}/Pippa-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Pippa"
  desc "Free, open-source local AI agent for macOS"
  homepage "https://heypippa.app/en/"

  livecheck do
    url "https://github.com/tschnorpfeil/pippa/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Pippa.app"

  zap trash: [
    "~/Library/Application Support/Pippa",
    "~/Library/Caches/io.github.tschnorpfeil.pippa",
    "~/Library/Preferences/io.github.tschnorpfeil.pippa.plist",
    "~/Library/Saved Application State/io.github.tschnorpfeil.pippa.savedState",
  ]
end
