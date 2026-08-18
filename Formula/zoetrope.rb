class Zoetrope < Formula
  desc "Watch a Claude Code session as a live flow graph"
  homepage "https://github.com/furkankly/zoetrope"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.1.0/zoetrope-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e7856eadbf086164b8cb1373cc27d8800b5b33243ca15e890f6e09f995fe00cd"
    end
    on_intel do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.1.0/zoetrope-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e3aa8580c70dad2941c4d80d58497498d3ba98c59d530907a728c603bdc1c92e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.1.0/zoetrope-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "960feb6a3ccf7f3ca87276d35e9e6cc27b4ba1206e3675ec085021cf9e3265d0"
    end
    on_intel do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.1.0/zoetrope-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0b3841f2679c5097e3083941ce1910253e02739b0b480713f7b5bb3eaadef5e"
    end
  end

  def install
    # The crate is `zoetrope`; the command you type is `zoe`.
    bin.install "zoe"
  end

  test do
    system "#{bin}/zoe", "--version"
  end
end
