class Envctl < Formula
  desc "macOS secrets CLI with names-only workflows for coding agents"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.5.0/envctl_0.5.0_darwin_arm64"
    sha256 "ae057fb3572d1957a5a2c766fdde80c5fe491d16e81f733dd3523572231256d5"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.5.0/envctl_0.5.0_darwin_amd64"
    sha256 "1d2c51e5df595b3161483d5c3047aa872801d8e0112a7adc108d60f801623930"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
