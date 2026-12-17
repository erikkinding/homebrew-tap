class Sk < Formula
  desc "Switch Kontext - quickly move between Kubernetes contexts and namespaces"
  homepage "https://github.com/erikkinding/sk"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.1/sk_darwin_arm64.tar.gz"
      sha256 "b22e5f56c8fc50632ba984db98e649bbc6f02a968397978f56313d46d319b986"
    end

    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.1/sk_darwin_amd64.tar.gz"
      sha256 "433328821b14f43a728d2dc30718bf0c810ab793d8a9a10639c2e8f9ebd234c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/erikkinding/sk/releases/download/v0.5.1/sk_linux_amd64.tar.gz"
      sha256 "63cd0aba3212bbe45774f5cccec54978d4d2f3a465610d5ed675380d24617e8b"
    end
  end

  def install
    bin.install "sk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sk -v 2>&1", 1)
  end
end
