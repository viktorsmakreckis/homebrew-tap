cask "galley" do
  version "1.2.2"
  sha256 "453f22f609d885910c4790cf45659cd83d1b23532676c142e2bf4560ee6dcaf9"

  url "https://github.com/viktorsmakreckis/galley/releases/download/v#{version}/Galley-#{version}-arm64.zip"
  name "Galley"
  desc "Native live-preview plain-text Markdown editor"
  homepage "https://github.com/viktorsmakreckis/galley"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Galley.app"
  binary "#{appdir}/Galley.app/Contents/SharedSupport/galley"

  zap trash: [
    "~/.config/galley",
    "~/Library/Application Support/Galley",
    "~/Library/Preferences/com.galley.app.plist",
  ]
end
