class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.11.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.1/mobius-darwin-arm64"
      sha256 "1d9b3af1902ae505d31ab4e7b725bd8a263de70e3b4852fcdc1ec8994d4132c2"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.1/mobius-darwin-amd64"
      sha256 "1b090d2379af7c44d7a40c10d9b8f020eaa758d330a7ba2b2dd910c72c83596e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.1/mobius-linux-arm64"
      sha256 "89acd149ccc370c4d61a228b184192212827725535d16e99bf667ed019905f9a"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.1/mobius-linux-amd64"
      sha256 "d8ad115fa83cba03cdf6d5c57bfeecf0c03f3af7dc7dd642e7f41fd90be1e753"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.11.1", shell_output("#{bin}/mobius --version 2>&1")
  end
end
