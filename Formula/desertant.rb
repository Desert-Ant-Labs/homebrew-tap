# Homebrew formula for desertant. This is the template: the release workflow fills in
# the version and checksums (Tools/render-formula), and Tools/publish-formula puts
# the result in Desert-Ant-Labs/homebrew-tap.
class Desertant < Formula
  desc "Run local LLMs and Desert Ant Labs on-device models on your machine"
  homepage "https://desertant.com"
  version "1.1.5"
  license :cannot_represent

  base = "https://github.com/Desert-Ant-Labs/desert-ant-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/desertant-darwin-arm64.tar.gz"
      sha256 "c72debdba20648cbe041177fdf220b286f8dcbc772458f90efd3d722283b2730"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/desertant-linux-arm64.tar.gz"
      sha256 "a8619611c3fd68f170db72a5049f329d2dc6edf44f48f6e9443b7944b124a717"
    end
    on_intel do
      url "#{base}/desertant-linux-x86_64.tar.gz"
      sha256 "4e9c743f7f0be2d1bb687363c0ee7713c4b9e9f427a6b0fb5fc9304f79d3338f"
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
