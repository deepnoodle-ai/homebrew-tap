class Mobius < Formula
  desc "CLI for the Mobius agent automation platform"
  homepage "https://mobiusops.com/"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.0/mobius-darwin-arm64"
      sha256 "d74b76ee70da7e97e56c8976b8f2d47229d5bf2e9f5427efa1fa1ad13a154b0c"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.0/mobius-darwin-amd64"
      sha256 "95324a46186de5f49ee38cc6fcc8db8d1a134165f50d781fecb9eadff95c6876"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.0/mobius-linux-arm64"
      sha256 "0346af297aec7e378b632e6716ff17b7cbafb829f0aa582d03732455f29a7a17"
    else
      url "https://github.com/deepnoodle-ai/mobius/releases/download/v0.11.0/mobius-linux-amd64"
      sha256 "1a1a06828c145dcce012b91e644f0074ffa9940c69404d03166331e3f227d264"
    end
  end

  def install
    binary = Dir["mobius-*"].first || "mobius"
    bin.install binary => "mobius"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/mobius --version 2>&1")
  end
end
