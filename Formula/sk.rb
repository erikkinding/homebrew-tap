class Sk < Formula
  desc "Switch Kontext - quickly move between Kubernetes contexts and namespaces"
  homepage "https://github.com/erikkinding/sk"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.2/sk_darwin_arm64.tar.gz"
      sha256 "e35a282ec860c7703927585e8c473cf44e7a280320537b3920380dc42c610c5e"
    end

    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.2/sk_darwin_amd64.tar.gz"
      sha256 "47e76b55fc5284336f78dd284232f96f1f396af99abf582e806a6f1a609ab285"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.2/sk_linux_amd64.tar.gz"
      sha256 "d985a23fd3d246d63cae39aa299667ca8350d521ebb0990b13a3374b39738980"
    end
  end

  def install
    bin.install "sk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sk -v 2>&1", 1)
  end
end
