cask "tinta" do
  version "0.1.11"
  sha256 "3e190948832b741d6dc0c8c8d4552aab55dbc22de8bc485361036dc6ea9c6e16"

  url "https://github.com/h4ck4life/tinta/releases/download/v#{version}/tinta-macos-universal.zip",
      verified: "github.com/h4ck4life/tinta/"
  name "Tinta"
  desc "Lean keyboard-first text editor with Git and Markdown/Mermaid preview"
  homepage "https://github.com/h4ck4life/tinta"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Tinta.app"

  zap trash: [
    "~/Library/Application Support/tinta",
  ]
end
