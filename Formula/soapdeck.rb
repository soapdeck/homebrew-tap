class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.8/soapdeck-v1.0.8-darwin-arm64.tar.gz"
      sha256 "64eaaba11ba58276c4aac8e1ce965e309706f02d9e5ae2deedcc4fb165e4bfb0"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.8/soapdeck-v1.0.8-darwin-amd64.tar.gz"
      sha256 "6e4bc2ddd0762e785603a64748a6a138ca73fed6ef96f320381c9fb304e8527c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.8/soapdeck-v1.0.8-linux-arm64.tar.gz"
      sha256 "18e71f8130a81af66b78cccf4f42bc6ea5d625e3469fa69308cce14e4b5cfd4d"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.8/soapdeck-v1.0.8-linux-amd64.tar.gz"
      sha256 "40df2005da4038e41150b0ebb51680b85bf003de25614f7dcd1ca1fcacf46f69"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "soapdeck"
    doc.install "README.md", "docs/user-guide.md", "docs/scripting.md"
    pkgshare.install "examples"
  end

  test do
    assert_match "soapdeck v#{version}", shell_output("#{bin}/soapdeck --version")
  end
end
