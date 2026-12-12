# Written by mobius-developer-release cask (scripts/release.sh publish) for each Mobius Developer
# release. Change the template in the mobius-developer repository, not this file.
cask "mobius-developer" do
  version "0.3.1"
  sha256 "41eb622996e4225e3ecc5997e2cea21bb3dc58082b6a3848acae3ce86c3685a0"

  url "https://releases.deepnoodle.ai/mobius-developer/releases/#{version}/Mobius-Developer-#{version}-darwin-arm64.dmg"
  name "Mobius Developer"
  desc "Agentic development environment for running many coding agents"
  homepage "https://deepnoodle.ai/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Mobius Developer.app"

  zap trash: "~/.mobius-developer"
end
