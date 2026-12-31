# Written by mobius-developer-release cask (scripts/release.sh publish) for each Mobius Developer
# release. Change the template in the mobius-developer repository, not this file.
cask "mobius-developer" do
  version "0.20.0"
  sha256 "08b5cd8e7e468e2e7064af598014641eb8e94d2efde5a84c7b1e07f334f5880b"

  url "https://downloads.deepnoodle.ai/mobius-developer/releases/#{version}/Mobius-Developer-#{version}-darwin-arm64.dmg"
  name "Mobius Developer"
  desc "Agentic development environment for running many coding agents"
  homepage "https://deepnoodle.ai/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Mobius Developer.app"

  zap trash: "~/.mobius-developer"
end
