class MusicaDesktop < Formula
  desc "Music player for Jellyfin, Navidrome and the music on your computer"
  homepage "https://github.com/codila125/musica-app"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.1.0/musica-desktop-0.1.0-macos-arm64.tar.gz"
      sha256 "9a20c8fde697f6888bd3980e7d8f3d423240f305d004152a954537a64b867f03"
    end
    on_intel do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.1.0/musica-desktop-0.1.0-macos-x86_64.tar.gz"
      sha256 "9f043064bf8c42769ad9f757b1d8b85e33a99d86cf5181a1a5f66ea056c1d215"
    end
    depends_on macos: :sonoma
  end

  on_linux do
    on_arm do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.1.0/musica-desktop-0.1.0-linux-arm64.tar.gz"
      sha256 "b1cf4a6f4eae47fb6b88285458a43746c6a5a12d3e2a41c837860895f982aaf2"
    end
    on_intel do
      url "https://github.com/codila125/musica-app/releases/download/desktop-v0.1.0/musica-desktop-0.1.0-linux-x86_64.tar.gz"
      sha256 "0b01fb1c2efb7b182565979d36bc1d54ef69a4bd6bccb9de6da88964d74eb238"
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
