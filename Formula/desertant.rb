# Homebrew formula for desertant. This is the template: the release workflow fills in
# the version and checksums (Tools/render-formula), and Tools/publish-formula puts
# the result in Desert-Ant-Labs/homebrew-tap.
class Desertant < Formula
  desc "Run local LLMs and Desert Ant Labs on-device models on your machine"
  homepage "https://desertant.com"
  version "1.1.0"
  license :cannot_represent

  base = "https://github.com/Desert-Ant-Labs/desert-ant-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/desertant-darwin-arm64.tar.gz"
      sha256 "a89ca613c11e7d4ec6fc8f6ffc90854fec4551750966fea21af92c03d462e9f8"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/desertant-linux-arm64.tar.gz"
      sha256 "b78ac3c6420fb5b912df8c46e9d6200a267d55f78e0f4245530fad041f1abd3e"
    end
    on_intel do
      url "#{base}/desertant-linux-x86_64.tar.gz"
      sha256 "76ddeb221b9893eacc0b843d4b2e2e12f84ee9565052dbf43460e7f1f0b4411d"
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
