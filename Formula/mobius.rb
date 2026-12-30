class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.17.0/mobius-darwin-arm64"
      sha256 "23cd55f276a112bd707e9773781ebd9ae8636e8307c8b2fb9e7686b1cebcebe5"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.17.0/mobius-darwin-amd64"
      sha256 "19c6b23f865a5fbad3ce6a5825e4dc0e2f76e8c626c31e093482d894bbe1c267"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.17.0/mobius-linux-arm64"
      sha256 "7b41f18ad7edb559ed6d2669be2283a1af0a6e4285cad1c8b2241124f4867157"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.17.0/mobius-linux-amd64"
      sha256 "227ee5fe96b721c534d7bebaa8d88026776ef18dd59f8ca9fbfa1d63c9af2e76"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.17.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
