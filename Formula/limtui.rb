class Limtui < Formula
  desc "See and use a Limrun cloud machine or phone from your terminal"
  homepage "https://limtui.furkankly.dev"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.1/limtui-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "7dec6cd39c6a454024348a11ff3ab32c0c47cb84bc00f77a51af3fa8bd513133"
    end
    on_intel do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.1/limtui-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "8047ef50202f2e24e858edd27d9881c223c34cffc01041662098a646a633bfe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.1/limtui-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "926b478827d2330d0779f60399716082bcf0e18e3f66b1a03c487eed48765258"
    end
    on_intel do
      url "https://github.com/furkankly/limtui/releases/download/v0.1.1/limtui-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c69b291d0052e22a6fd17871e84492aa591ace72cf114bda0cb50542d475cd7"
    end
  end

  def install
    bin.install "limtui"
  end

  test do
    system "#{bin}/limtui", "--version"
  end
end
