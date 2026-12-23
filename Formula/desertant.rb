# Homebrew formula for desertant. This is the template: the release workflow fills in
# the version and checksums (Tools/render-formula), and Tools/publish-formula puts
# the result in Desert-Ant-Labs/homebrew-tap.
class Desertant < Formula
  desc "Run local LLMs and Desert Ant Labs on-device models on your machine"
  homepage "https://desertant.com"
  version "1.2.1"
  license :cannot_represent

  base = "https://github.com/Desert-Ant-Labs/desert-ant-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/desertant-darwin-arm64.tar.gz"
      sha256 "d1704d2fc853e838a285978b4464088689c321575970d04605abf0ed91faac7e"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/desertant-linux-arm64.tar.gz"
      sha256 "ce98ddb35539f4cdcdd4138633f9c0e02098b18f118c537fb498f882c137a1e3"
    end
    on_intel do
      url "#{base}/desertant-linux-x86_64.tar.gz"
      sha256 "11a230a685a1997b0b776a68edac68017a1bf7d6f8f9224fb2843c9bc392f86b"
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
