class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.12.0/mobius-darwin-arm64"
      sha256 "33c2cefa24726f5cd081fbd8daa6fe4edc86777255d01c8f0d4982b0e2e8b442"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.12.0/mobius-darwin-amd64"
      sha256 "56df69b75d85247ccf7971783c71c7da10773899ed34aeeb8ddd68f6202b4725"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.12.0/mobius-linux-arm64"
      sha256 "9460b0a3f5d1128e41b61a2df626a4d89bdb3b613c45f00f39235b1c35dedeb1"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.12.0/mobius-linux-amd64"
      sha256 "5bfc00e4bc96902e884ec8761921d128fb7f30e4f4167fe62a034d67ae263fcc"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
