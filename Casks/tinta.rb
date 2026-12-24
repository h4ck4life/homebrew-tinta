cask "tinta" do
  version "0.1.7"
  sha256 "4eec78f42fac8a9a3eb5b03ad75ec18072c841447dcc9646b1079229bb5aed0a"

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
