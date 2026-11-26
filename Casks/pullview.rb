cask "pullview" do
  version "0.1.0"
  sha256 "7de154d7b3fbfb6f56bc555136b53798a73d6bce30cb48f23cb0f96ded64f25a"

  url "https://github.com/philippgerard/pullview/releases/download/v#{version}/PullView-#{version}.zip"
  name "PullView"
  desc "Menu bar app for GitHub pull requests, merge queues, stacks and CI checks"
  homepage "https://github.com/philippgerard/pullview"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "PullView.app"

  uninstall quit: "io.github.philippgerard.pullview"

  zap trash: "~/Library/Preferences/io.github.philippgerard.pullview.plist"
end
