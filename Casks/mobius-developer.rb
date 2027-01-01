# Written by mobius-developer-release cask (scripts/release.sh publish) for each Mobius Developer
# release. Change the template in the mobius-developer repository, not this file.
cask "mobius-developer" do
  version "0.20.1"
  sha256 "a0a63388f31a90b72fde881a0a6f17543bfbd6ed6941fbf6b5f039432b82b4c6"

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
