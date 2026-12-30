class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.16.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.1/mobius-darwin-arm64"
      sha256 "314a93a272209e0d8a2915ed7fe52bec7361342ae3b60147b56444a8ebaf0098"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.1/mobius-darwin-amd64"
      sha256 "cb2374ed1a2e9e1d077f1dcd4e2a2c12ff150648a375de504aac71c869c8cfbf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.1/mobius-linux-arm64"
      sha256 "59864d9ca80872e05a3191df08229970b1cea64dc07ecb6d5a9bcadd6c96d27a"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.1/mobius-linux-amd64"
      sha256 "f4be66283ef3354131128c836a047c42a6ce028d4df61faf63a335ab845bf4b0"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.16.1", shell_output("#{bin}/mobius --version 2>&1")
  end
end
