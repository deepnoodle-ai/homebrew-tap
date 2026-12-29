# Written by mobius-developer-release cask (scripts/release.sh publish) for each Mobius Developer
# release. Change the template in the mobius-developer repository, not this file.
cask "mobius-developer" do
  version "0.18.0"
  sha256 "3c62311d174afd1372288b86522822e2786b63122d6c5153a76da898e909b8f7"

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
