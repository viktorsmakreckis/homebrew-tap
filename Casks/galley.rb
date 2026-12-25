cask "galley" do
  version "1.1.1"
  sha256 "552e75f6689f5e043c24faa7b56904d242d8f34e606e1cfbf50fcc189ab4c561"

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
