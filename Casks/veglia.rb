cask "veglia" do
  version "0.5"
  sha256 "163a1d498756bd5ee19ba459f474146ce737108aef1b8a12db43cccd82fc4526"

  url "https://github.com/rroossaarroossaa/Veglia/releases/download/v#{version}/Veglia.zip"
  name "Veglia"
  desc "Menu bar candle that prevents sleep while a coding agent is working"
  homepage "https://github.com/rroossaarroossaa/Veglia"

  depends_on macos: :monterey

  app "Veglia.app"

  uninstall quit: "com.rosathings.veglia"

  zap trash: [
    "~/Library/Application Support/Veglia",
    "~/Library/Preferences/com.rosathings.veglia.plist",
  ]

  caveats <<~EOS
    Veglia is not notarized, so macOS blocks its first launch. Open it once, then allow it in
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
