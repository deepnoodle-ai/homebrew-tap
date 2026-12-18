class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.14.0/mobius-darwin-arm64"
      sha256 "53b9e2bbfd6fd330dacaded9e3e5354fb641dc1c6ffef4735af2206647e5cf50"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.14.0/mobius-darwin-amd64"
      sha256 "eabb4e6788b1c82e1c2f630d427f3aa3e9e0d7ceb66c315bec78a9faaaf315d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.14.0/mobius-linux-arm64"
      sha256 "cef0f3bf16b7fe21fe411346f856e5ef727dc7cd8f60968b84cdb9857522fd4b"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.14.0/mobius-linux-amd64"
      sha256 "334cd4d99b96a4a416d492a139ccccbbb2c5f38b0720d4fb337eafff7789959b"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
