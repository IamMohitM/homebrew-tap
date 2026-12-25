cask "flit" do
  version "1.0.1"
  sha256 "f3a6fa586bceffc6b54c8de4a6cb2ec4630f0a7174e536f37b29404af393944c"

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
