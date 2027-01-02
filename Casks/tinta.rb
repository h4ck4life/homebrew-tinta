cask "tinta" do
  version "0.5.1"
  sha256 "090e23c6965104ccb6fba6800048b6d3f64acf6b6d48d10b0d3c9b2fc5cbe68c"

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
