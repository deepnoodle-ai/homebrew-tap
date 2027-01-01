class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.18.0/mobius-darwin-arm64"
      sha256 "5840b07473e218c40e6960c8acb4615ef87fcf3b00d2cbee5b380260fcb5bfb9"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.18.0/mobius-darwin-amd64"
      sha256 "fedf0f6c62f471a4006989857b5b77f753195211784fb33674edd3e6c9331481"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.18.0/mobius-linux-arm64"
      sha256 "8c49703a4c0cfd137742e094e0147188fbb8788c1b16bdeb048659596d9e63ed"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.18.0/mobius-linux-amd64"
      sha256 "b8d494b5dfb618d22e9059886eb5c4241e2212bb5085c4fb7d3458122c5d7542"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.18.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
