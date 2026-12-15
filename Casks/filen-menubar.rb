cask "filen-menubar" do
  version "0.1.39"
  sha256 "3e3ab892c1f1271add82506adbf99f69bbb0d94ce65da8383644eb45af5a1983"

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
