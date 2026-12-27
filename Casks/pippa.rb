cask "pippa" do
  version "1.7.0,1155"
  sha256 "7cd2456fd6d25aad0503595a67c131e5dfac59c6669b768ea01d64458783ec89"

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
