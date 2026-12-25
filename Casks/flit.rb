cask "flit" do
  version "1.0.2"
  sha256 "e4c2f87b9b54384a36fab259a72d85765802cfba218d0321e0bcda9267621162"

  url "https://github.com/IamMohitM/flit/releases/download/v#{version}/Flit.dmg"
  name "Flit"
  desc "Window switcher with previews and search"
  homepage "https://github.com/IamMohitM/flit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Flit.app"

  uninstall quit: "dev.flit.switcher"

  zap trash: [
    "~/Library/Application Support/Flit",
    "~/Library/Preferences/dev.flit.switcher.plist",
    "~/Library/Preferences/FlitSettings.plist",
  ]
end
