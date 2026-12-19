# Homebrew formula for desertant. This is the template: the release workflow fills in
# the version and checksums (Tools/render-formula), and Tools/publish-formula puts
# the result in Desert-Ant-Labs/homebrew-tap.
class Desertant < Formula
  desc "Runs Desert Ant Labs on-device models from the terminal"
  homepage "https://github.com/Desert-Ant-Labs/desert-ant-cli"
  version "1.0.5"
  license "MIT"

  base = "https://github.com/Desert-Ant-Labs/desert-ant-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/desertant-darwin-arm64.tar.gz"
      sha256 "b09f32a573a3b46923b2e88c74a11e6d55d41daec71af7831a86c2c9fd00eea4"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/desertant-linux-arm64.tar.gz"
      sha256 "628cfd3106b54e8f9e692a38fd1a1a15d223e6e5e84ee7d0f657fed5eb7ca82e"
    end
    on_intel do
      url "#{base}/desertant-linux-x86_64.tar.gz"
      sha256 "a546e240ce7d7891e53fbcc56295292af584f6dc7157a9a3d27501fd43844820"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sonoma

  def install
    # The binary looks for its resource bundles and fonts beside itself.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"desertant"
    bin.install_symlink libexec/"desertant" => "da"
  end

  # The model cache under ~/Library/Caches/desert-ant-models is shared with every
  # Desert Ant app, so uninstalling desertant leaves it in place.

  def caveats
    <<~EOS
      Run guided setup to detect your hardware and pick your first local model:
        da init

      Or jump straight into web chat, terminal chat, or Benchmark:
        da serve --open
        da chat
        da bench --ui
    EOS
  end

  test do
    assert_match "desert-ant-core", shell_output("#{bin}/desertant --version")
  end
end
