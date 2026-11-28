cask "filen-menubar" do
  version "0.1.38"
  sha256 "73dff979ee159a8d15698403d1c38ad9b7a57f504c39f4a8b325b18ba8726124"

  url "https://github.com/philippgerard/filen-menubar/releases/download/v#{version}/Filen.Menubar_#{version}_aarch64.dmg"
  name "Filen Menubar"
  desc "Menu bar controller for Filen cloud sync"
  homepage "https://github.com/philippgerard/filen-menubar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Filen Menubar.app"

  uninstall quit: "io.filen.menubar"

  zap trash: [
    "~/Library/Caches/io.filen.menubar",
    "~/Library/Logs/io.filen.menubar",
    "~/Library/Saved Application State/io.filen.menubar.savedState",
  ]
end
