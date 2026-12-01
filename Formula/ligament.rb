class Ligament < Formula
  desc "Graph a coding agent draws, that you can rewire and hand back"
  homepage "https://ligament.furkankly.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.1/ligament-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7d5216548ef3e34d57f5116efafb6275cd1c44a10ca3f09d83ed87fe852ea384"
    end
    on_intel do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.1/ligament-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "80558d5e1b81c73e74fec46d3ae874c7aee39a75806696f17cbb0fcd55c7b92b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.1/ligament-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "291607f397b16817fbfc87a95c837e54e7e174478bf3d3a4f6b47b05896861a0"
    end
    on_intel do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.1/ligament-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "090c666847a8500758c8bf76c6b34b30e3b437811b4e65a61d5c4f0ffeb152e4"
    end
  end

  def install
    bin.install "ligament"
  end

  test do
    system "#{bin}/ligament", "version"
  end
end
