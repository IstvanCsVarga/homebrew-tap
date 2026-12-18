cask "strongroom" do
  version "2.2.0"
  sha256 "ef8eab8eb1012f616c5d0162be39c27eb55d219f115d8646e9c613184b3479d1"

  url "https://github.com/IstvanCsVarga/strongroom/releases/download/v#{version}/Strongroom-#{version}.dmg"
  name "Strongroom"
  desc "Browse and manage the contents of Azure Key Vault"
  homepage "https://github.com/IstvanCsVarga/strongroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Strongroom.app"

  uninstall quit: "io.github.istvancsvarga.strongroom"

  zap trash: [
    "~/Library/Application Support/Strongroom",
    "~/Library/Caches/io.github.istvancsvarga.strongroom",
    "~/Library/Preferences/io.github.istvancsvarga.strongroom.plist",
    "~/Library/WebKit/io.github.istvancsvarga.strongroom",
  ]

  caveats <<~EOS
    Strongroom is not signed with a certificate from Apple yet, so macOS refuses
    to open it the first time. Open it once, choose Done, then go to System
    Settings, Privacy & Security, and choose Open Anyway.

    Sign out in Strongroom's settings before you uninstall it. That deletes your
    sign-in from the Keychain.
  EOS
end
