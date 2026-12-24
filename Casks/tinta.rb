cask "tinta" do
  version "0.1.3"
  sha256 "4e19edc7f5e1a1fc8ef520dfb8613a436cce88b20f6157fdd91503e42f3ba9c3"

  url "https://github.com/h4ck4life/tinta/releases/download/v#{version}/tinta-macos-universal.zip",
      verified: "github.com/h4ck4life/tinta/"
  name "Tinta"
  desc "Lean keyboard-first text editor with Git and Markdown/Mermaid preview"
  homepage "https://github.com/h4ck4life/tinta"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Tinta.app"

  zap trash: [
    "~/Library/Application Support/tinta",
  ]
end
