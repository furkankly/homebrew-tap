class Limtui < Formula
  desc "See and use a Limrun cloud machine or phone from your terminal"
  homepage "https://limtui.furkankly.dev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.0/limtui-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "aa50ea9cabf4e6e1309cb498e73b92db7823bd4ba2809652b717508c26944b3a"
    end
    on_intel do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.0/limtui-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "eb1ab82efb7095143f7502ce3de60d5fafe522e639c7b4c91ac550cb97402e45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.0/limtui-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d64ce2496cbbd5ab873b2793c780a38536628d65923dd84b250ee925ce87e48"
    end
    on_intel do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.0/limtui-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e5f7b1571f0af7a2b7f178a37caa6f856d28785c415582fb05c56c0b2967f8a"
    end
  end

  def install
    bin.install "limtui"
  end

  test do
    system "#{bin}/limtui", "--version"
  end
end
