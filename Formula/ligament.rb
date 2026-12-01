class Ligament < Formula
  desc "Graph a coding agent draws, that you can rewire and hand back"
  homepage "https://ligament.furkankly.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.0/ligament-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9af3f53f080583931607c63a07af2520728afbba8a546117f9da68da4ca94f4f"
    end
    on_intel do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.0/ligament-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "498d77c224bae637de62c76b26853c4c5cd134f57eed669f5aff2bb575441fff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.0/ligament-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0a9568e3a192ab7d21e98116514aa336b6c3eee92d1141fd907849d6b8c337c7"
    end
    on_intel do
      url "https://github.com/furkankly/ligament/releases/download/v0.1.0/ligament-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cfe033f30b4ee033a9f4a0176c6aea4e982216d4cf2a369bf580e470d5fb4a79"
    end
  end

  def install
    bin.install "ligament"
  end

  test do
    system "#{bin}/ligament", "version"
  end
end
