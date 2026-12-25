# Homebrew formula for desertant. This is the template: the release workflow fills in
# the version and checksums (Tools/render-formula), and Tools/publish-formula puts
# the result in Desert-Ant-Labs/homebrew-tap.
class Desertant < Formula
  desc "Run local LLMs and Desert Ant Labs on-device models on your machine"
  homepage "https://desertant.com"
  version "1.4.0"
  license :cannot_represent

  base = "https://github.com/Desert-Ant-Labs/desert-ant-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/desertant-darwin-arm64.tar.gz"
      sha256 "4d401dc9c9cb77efee19c1bf2ba64849c33064f48eca7c83cbb113080895c1a3"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/desertant-linux-arm64.tar.gz"
      sha256 "427e0d1419c4f05f11be1312d58ca2dbedf90229244a6c1da5f44a3dda0d89eb"
    end
    on_intel do
      url "#{base}/desertant-linux-x86_64.tar.gz"
      sha256 "765e0757d294b24112fb6d1d466035998044a97c211016c82c5fd4a3af08c45b"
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
