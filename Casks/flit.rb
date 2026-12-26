cask "flit" do
  version "1.0.3"
  sha256 "e7a78922c317dc2cd8be140c63baa403316345000a8c5b581306a67700552dde"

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
