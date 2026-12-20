cask "galley" do
  version "1.0.0"
  sha256 "6e1e34b65d7ecc7569d0d96551ee7032973f1a80b151c334fb44dda13c29a5d1"

  url "https://github.com/viktorsmakreckis/galley/releases/download/v#{version}/Galley-#{version}-arm64.zip"
  name "Galley"
  desc "Native live-preview plain-text Markdown editor"
  homepage "https://github.com/viktorsmakreckis/galley"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Galley.app"
  binary "#{appdir}/Galley.app/Contents/SharedSupport/galley"

  zap trash: [
    "~/.config/galley",
    "~/Library/Application Support/Galley",
    "~/Library/Preferences/com.galley.app.plist",
  ]
end
