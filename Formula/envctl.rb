class Envctl < Formula
  desc "Keep API keys in your Keychain; coding agents ask by name, you type the key"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.6.0/envctl_0.6.0_darwin_arm64"
    sha256 "1d8275e0ea14443d1c7c71acf549da02486d84d3bbebe0cff114e90e17803dac"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.6.0/envctl_0.6.0_darwin_amd64"
    sha256 "a099ab8abd8ef08bbda5b5a788ff1d591ca6cb7cc9d21a0f7b0b4c808ed530e9"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
