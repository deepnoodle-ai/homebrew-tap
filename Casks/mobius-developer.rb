# Written by mobius-developer-release cask (scripts/release.sh publish) for each Mobius Developer
# release. Change the template in the mobius-developer repository, not this file.
cask "mobius-developer" do
  version "0.12.1"
  sha256 "fb7378471694d76f8c45f4b7febe582c2c1db88f27cb18033adf3600eb896166"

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
