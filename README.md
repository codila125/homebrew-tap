# Homebrew Tap

Homebrew formulae for [codila125](https://github.com/codila125)'s projects.

## Usage

```bash
brew tap codila125/tap
brew install musica          # terminal player
brew install --cask musica-app  # desktop app for macOS, in Applications
brew install musica-desktop  # desktop app for Linux, or macOS without Applications
```

## Formulae

| Formula | Description |
| --- | --- |
| [`musica`](https://github.com/codila125/musica) | Terminal-based music player with a retro cassette UI and Jellyfin/Subsonic API support |
| [`musica-desktop`](https://github.com/codila125/musica-app) | Music player for macOS and Linux that plays Jellyfin, Navidrome and the music on your computer |
| [`musica-app`](https://github.com/codila125/musica-app) (cask) | The same desktop app for macOS, installed into Applications |

## Notes

- Formulae live in `Formula/` and casks in `Casks/`.
- Update a formula after a new upstream release by bumping the `url` tag and
  `sha256` checksum.
- Issues and feature requests for individual tools should be filed in their
  respective repositories.
