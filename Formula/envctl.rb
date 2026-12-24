class Envctl < Formula
  desc "Keep API keys in your Keychain; coding agents ask by name, you type the key"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.5.1/envctl_0.5.1_darwin_arm64"
    sha256 "a03c75c991c3d68f1096db9c9b4d63aad62f79b9812e19f630ff61e180e4be4a"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.5.1/envctl_0.5.1_darwin_amd64"
    sha256 "222ee3e2124d0a8a540cec6452db2605cd1e8539edf9df532e7beeaa1a644930"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
