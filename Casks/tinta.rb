cask "tinta" do
  version "0.5.0"
  sha256 "81c57c820f3497a33f72c7393cb0361df027d784f25d23e722585046fab66684"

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
