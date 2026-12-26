class Envctl < Formula
  desc "Keep API keys in your Keychain; coding agents ask by name, you type the key"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.8.0/envctl_0.8.0_darwin_arm64"
    sha256 "b2e2d35a9639ffad8df46205d5ee38102a0865924c7176d675fc00ceafcef97a"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.8.0/envctl_0.8.0_darwin_amd64"
    sha256 "acacdd65f6a39690d6b2eb8d010ba53d3eb70830e573ec9c95e2c422cabb1486"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
