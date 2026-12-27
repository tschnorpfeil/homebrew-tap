cask "pippa" do
  version "1.8.0,1156"
  sha256 "430d50e850cb007ee4b86cef63328b469e01f7b0f8c4c6ad21adb1ba5d3ecb13"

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
