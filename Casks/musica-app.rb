cask "musica-app" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "e628f5d39022655926f079f74d854e8b515612c9c862f339d08fc076d68503c6",
         intel: "a696636adc6468d53cabfa85feb3ec80b48bc4cdd35a3514896a833b17879ce1"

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
