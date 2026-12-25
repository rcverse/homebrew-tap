class Envctl < Formula
  desc "Keep API keys in your Keychain; coding agents ask by name, you type the key"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.7.0/envctl_0.7.0_darwin_arm64"
    sha256 "bb26c62be59a3464e6c6da9b3e09344944588c5b6d5532af65a4f5049fd852e3"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.7.0/envctl_0.7.0_darwin_amd64"
    sha256 "b84401d218fdfc4f38d498b0b9e5538e3f36d7b4098f959e36a3d0775cc8e2b9"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
