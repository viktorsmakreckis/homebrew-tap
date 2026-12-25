cask "galley" do
  version "1.2.0"
  sha256 "915473cfc7d60b9771b1fe3f9629ff808fd182fa0f9e892bd7f6d393700969f7"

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
