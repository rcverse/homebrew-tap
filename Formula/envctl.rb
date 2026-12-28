class Envctl < Formula
  desc "Keep API keys in your Keychain; coding agents ask by name, you type the key"
  homepage "https://github.com/rcverse/envctl"
  license "MIT"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/rcverse/envctl/releases/download/v0.9.0/envctl_0.9.0_darwin_arm64"
    sha256 "e8399a529d5c805b5a91dab27f1a75fdfcaa5835289dcffca182bc403458e52d"
  else
    url "https://github.com/rcverse/envctl/releases/download/v0.9.0/envctl_0.9.0_darwin_amd64"
    sha256 "fa80d8d86a1a71c29b41ad0bf48cfd33a8d279eae47e7dc13b1e21ba470a84a1"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "envctl_#{version}_darwin_#{arch}" => "envctl"
  end

  test do
    assert_equal "envctl #{version}", shell_output("#{bin}/envctl --version").strip
  end
end
