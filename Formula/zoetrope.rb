class Zoetrope < Formula
  desc "Watch a Claude Code session as a live flow graph"
  homepage "https://github.com/furkankly/zoetrope"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.2.0/zoetrope-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b47f7b440a8314a18735a8964a5137ea3ea7c53bde5cca031cf8d1a4c15e413"
    end
    on_intel do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.2.0/zoetrope-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "920d506c081dfa621325e994ec45cf490f7572b371f39e56a87b4e8bb6caebd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.2.0/zoetrope-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "364142829c15beed1c81695b85433e3994fd8b5b2c49ccd326b3d4722e9f331b"
    end
    on_intel do
      url "https://github.com/furkankly/zoetrope/releases/download/v0.2.0/zoetrope-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "62e73697984c1228c55367a224598374a241d3638881af88949929ea33eb5bef"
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
