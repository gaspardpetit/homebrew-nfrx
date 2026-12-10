class NfrxLlm < Formula
  desc "nfrx LLM worker"
  homepage "https://github.com/gaspardpetit/nfrx"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.1/nfrx_darwin_arm64_v0.10.1.tar.gz"
      sha256 "ca80587992c1186f301b5966fbfeb7fe4ae6ea5af4216855b989f0e7d139dfa2"
    end

    on_intel do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.1/nfrx_darwin_amd64_v0.10.1.tar.gz"
      sha256 "350abc5d1a53e56f2c155574a5f279ce6745282d70099f0fa6d76d63fbee56cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.1/nfrx_linux_arm64_v0.10.1.tar.gz"
      sha256 "41f479da15b067a6988cefcbb9fbfc517179f6ed4429619b9cbc8d1c6ae78c71"
    end

    on_intel do
      url "https://github.com/gaspardpetit/nfrx/releases/download/v0.10.1/nfrx_linux_amd64_v0.10.1.tar.gz"
      sha256 "b6151f6375484e25a635d9f5acbbe8c557c84824108191dfbc401a7a6cfe4ce8"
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
