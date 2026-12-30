class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.0/mobius-darwin-arm64"
      sha256 "77b773666d7d5c60076d95e2fbb99073ef601843756b5ad2cd2edb691aaaaaef"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.0/mobius-darwin-amd64"
      sha256 "6af2ee8f1e6d0c0c18f494c0916d8adec981e3fee5b07e010bbc6e7a816ae1af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.0/mobius-linux-arm64"
      sha256 "7652d2ec5b6ab2ff1f4dda0eaf12c670ea60bd8421cb861dd521721aba5930c5"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.16.0/mobius-linux-amd64"
      sha256 "758db49abb6806ebf591648f99490948860cf5c329f8f0962daa6a4a9699ce17"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.16.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
