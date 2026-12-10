class NfrxLlm < Formula
  desc "nfrx LLM worker"
  homepage "https://github.com/gaspardpetit/nfrx"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.0/nfrx_darwin_arm64_v0.10.0.tar.gz"
      sha256 "a8104d545c1d20555459e8b7f74cc0cf457d9e03377ce8b8ffff2bdf2be4ec63"
    end

    on_intel do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.0/nfrx_darwin_amd64_v0.10.0.tar.gz"
      sha256 "be025db2a7a9faff398d5bcadddd641858a9bac740b8927ceb69f523ee6657a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.0/nfrx_linux_arm64_v0.10.0.tar.gz"
      sha256 "1296894d703a7ee55c9755e7fec04b69be191b058dc8c289b7cc1f0f694fe95a"
    end

    on_intel do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.0/nfrx_linux_amd64_v0.10.0.tar.gz"
      sha256 "2475817a050a048caf16daf032e033e5297f284d229b17936513628680d7f7a4"
    end
  end

  def install
    chmod 0755, "nfrx-llm"
    bin.install "nfrx-llm"
  end

  test do
    system "#{bin}/nfrx-llm", "--version"
  end
end
