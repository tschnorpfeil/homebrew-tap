cask "pippa" do
  version "1.9.0,1166"
  sha256 "e54924ea2c14841b8ff53d066f31cbc29c69f1e8e7bcc07424ab7a0c13fd9180"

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
