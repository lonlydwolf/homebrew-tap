cask "animetro" do
  version "1.4.0"
  sha256 "0ee006d8e998ef1434014159b43061f1cf8f4265cbfdb5034231e65807ca7ca0"

  url "https://github.com/lonlydwolf/animetro/releases/download/v#{version}/Animetro-#{version}-macOS.dmg"
  name "Animetro"
  desc "Anime watch orders as metro lines, with live AniList data"
  homepage "https://github.com/lonlydwolf/animetro"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Animetro.app"

  zap trash: [
    "~/Library/Caches/local.animetro",
    "~/Library/HTTPStorages/local.animetro",
    "~/Library/Preferences/local.animetro.plist",
    "~/Library/Saved Application State/local.animetro.savedState",
    "~/Library/WebKit/local.animetro",
  ]

  caveats <<~EOS
    Animetro isn't notarized by Apple, so macOS stops each new version the first
    time you open it.
      macOS 15 or later: open Animetro, click Done, then go to System Settings >
        Privacy & Security, scroll down, click Open Anyway and confirm.
      macOS 13 or 14: right-click Animetro in Applications, choose Open, then
        click Open.
  EOS
end
