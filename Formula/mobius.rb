class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.15.0/mobius-darwin-arm64"
      sha256 "b5450e48364035eea7d0970a31ba385c42d0e21d6a9696e43035671c08541d07"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.15.0/mobius-darwin-amd64"
      sha256 "8cdb87e488c0b7597cba9234c09d0f6bb881bc56df56facf4620e8c3f99c82fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.15.0/mobius-linux-arm64"
      sha256 "dfcae93825a0b5a5d3b0615fca372a17be16698bfc5aabcfd20e21982913b0bd"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.15.0/mobius-linux-amd64"
      sha256 "daa00cb6a8c0eddc667ee3c77c7471b70ed5541ac63cef4ac574d843aef0390b"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.15.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
