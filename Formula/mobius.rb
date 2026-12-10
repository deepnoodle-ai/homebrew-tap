class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.13.0/mobius-darwin-arm64"
      sha256 "3974d0980aa7c0f93c754ebfaa57c233529ac7a43d49d835a5939ec9ba55767b"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.13.0/mobius-darwin-amd64"
      sha256 "023bab7faf999b093bd54cbbfd4a34925a554b9cf87393bf90c0f6741c3cd781"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.13.0/mobius-linux-arm64"
      sha256 "baf9e566ccb0fe005b95e19b2444f414d8622afca586a9cb58d5a2edba09d3f0"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.13.0/mobius-linux-amd64"
      sha256 "a6db33d4049a6861257263c5fe3ac1355802564cde1e93b5a463373acda68cb5"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
