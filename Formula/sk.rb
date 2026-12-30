class Sk < Formula
  desc "Switch Kontext - quickly move between Kubernetes contexts and namespaces"
  homepage "https://github.com/erikkinding/sk"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.3/sk_darwin_arm64.tar.gz"
      sha256 "8c9bb655361b4a0bf3eefbaf9a6fddbf05eef33ed43fe600f8ddd1afcf188e2a"
    end

    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.3/sk_darwin_amd64.tar.gz"
      sha256 "583bfc291314fe591ed5fcc0deb6b25f874d0468b1b06152b48ac91dffa2f880"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.3/sk_linux_amd64.tar.gz"
      sha256 "6a3cd2fbf849aef138a13a292df7f07ab1eb5241c7839a3a9ebb63e263e02292"
    end
  end

  def install
    bin.install "sk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sk -v 2>&1", 1)
  end
end
