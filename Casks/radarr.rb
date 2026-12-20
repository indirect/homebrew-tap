cask "radarr" do
  version "4.1.0.6175"
  sha256 "cba7916c86a54d59b35506677620a4f9dc3de4aa45cea916d0b62d194244e93c"
  url "https://github.com/Radarr/Radarr/releases/download/v#{version}/Radarr.master.#{version}.osx-app-core-#{arch}.zip"
  name "Radarr"
  desc "Fork of Sonarr to work with movies à la Couchpotato"
  homepage "https://radarr.video/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Radarr.app"

  postflight_steps do
    run "codesign --force --deep -s - /Applications/Radarr.app"
  end

  zap trash: [
    "~/.config/Radarr",
  ]
end
