cask "pullview" do
  version "0.3.1"
  sha256 "0f46435471c3c770d219ccf29ae7f9990e00b8b71a43fe9ed7997e21432c6e1b"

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
