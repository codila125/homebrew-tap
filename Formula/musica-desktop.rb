class MusicaDesktop < Formula
  desc "Music player for Jellyfin, Navidrome and the music on your computer"
  homepage "https://github.com/codila125/musica-app"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.2.0/musica-desktop-0.2.0-macos-arm64.tar.gz"
      sha256 "e628f5d39022655926f079f74d854e8b515612c9c862f339d08fc076d68503c6"
    end
    on_intel do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.2.0/musica-desktop-0.2.0-macos-x86_64.tar.gz"
      sha256 "a696636adc6468d53cabfa85feb3ec80b48bc4cdd35a3514896a833b17879ce1"
    end
    depends_on macos: :sonoma
  end

  on_linux do
    on_arm do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.2.0/musica-desktop-0.2.0-linux-arm64.tar.gz"
      sha256 "b9ddc8c3eb2b524abc9691808b97636d7e2888b9b34b0041016c81e75850eb97"
    end
    on_intel do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.2.0/musica-desktop-0.2.0-linux-x86_64.tar.gz"
      sha256 "a8c9c76a57f7d3c51c94a68c9de590af74be33ec602a87e4e4559361bedab0dd"
    end
    depends_on "alsa-lib"
    depends_on "dbus"
    depends_on "vulkan-loader"
  end

  def install
    if OS.mac?
      prefix.install "Musica.app"
      (bin/"musica-desktop").write <<~SH
        #!/bin/sh
        exec /usr/bin/open -a "#{opt_prefix}/Musica.app" "$@"
      SH
    else
      libexec.install "bin/musica-desktop"
      libraries = %w[alsa-lib dbus vulkan-loader].map { |name| Formula[name].opt_lib }.join(":")
      # The program looks for these libraries only where the system keeps its own. APPIMAGE is where
      # Rune reads the address to start at login: this one stays the same after an upgrade.
      (bin/"musica-desktop").write <<~SH
        #!/bin/sh
        export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}#{libraries}"
        export APPIMAGE="#{opt_bin}/musica-desktop"
        exec "#{opt_libexec}/musica-desktop" "$@"
      SH
      share.install Dir["share/*"]
    end
  end

  def caveats
    on_macos do
      <<~TEXT
        Start Musica with `musica-desktop`. To see it in Applications and Spotlight:
          ln -sfn "#{opt_prefix}/Musica.app" /Applications/Musica.app
      TEXT
    end
  end

  test do
    program = bin/"musica-desktop"
    program = prefix/"Musica.app/Contents/MacOS/musica-desktop" if OS.mac?
    assert_match version.to_s, shell_output("#{program} --version")
  end
end
