cask "pullview" do
  version "0.4.0"
  sha256 "8d58ea70e8c7b00d42ab0f7ef637925c81c314ade96838e8572aebc94302aa1c"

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
