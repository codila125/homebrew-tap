cask "musica-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "9a20c8fde697f6888bd3980e7d8f3d423240f305d004152a954537a64b867f03",
         intel: "9f043064bf8c42769ad9f757b1d8b85e33a99d86cf5181a1a5f66ea056c1d215"

  url "https://github.com/codila125/musica-app/releases/download/desktop-v#{version}/musica-desktop-#{version}-macos-#{arch}.tar.gz"
  name "Musica"
  desc "Music player for Jellyfin, Navidrome and the music on your computer"
  homepage "https://github.com/codila125/musica-app"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "musica-desktop/Musica.app"

  uninstall quit: "np.com.psbaral.musica.desktop"

  zap trash: [
    "~/Library/Application Support/np.com.psbaral.musica.desktop",
    "~/Library/Caches/np.com.psbaral.musica.desktop",
    "~/Library/Preferences/np.com.psbaral.musica.desktop.plist",
  ]

  caveats <<~TEXT
    Musica is not signed with a paid Apple account, so macOS may block it the first time.
    Open it once, then choose Open Anyway in System Settings > Privacy & Security.
  TEXT
end
