cask "pullview" do
  version "0.3.2"
  sha256 "2c26e35cd1b8b141186121efdad105abc30e7d3cb2ae94abe1589360296cd545"

  url "https://github.com/philippgerard/pullview/releases/download/v#{version}/PullView-#{version}.zip"
  name "PullView"
  desc "Menu bar app for GitHub pull requests, merge queues, stacks and CI checks"
  homepage "https://github.com/philippgerard/pullview"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PullView.app"

  uninstall quit: "io.github.philippgerard.pullview"

  zap trash: "~/Library/Preferences/io.github.philippgerard.pullview.plist"
end
