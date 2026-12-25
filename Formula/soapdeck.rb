class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.1/soapdeck-v1.1.1-darwin-arm64.tar.gz"
      sha256 "d79ed11c8759e0ee1f2a20896eea9eb4e1e0d49e93b9db3691f39d287d41e715"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.1/soapdeck-v1.1.1-darwin-amd64.tar.gz"
      sha256 "532fb8d73b6d836a36fcfdf3b3a8e0f6d11ef92ce4e7c0c0c827abf8bbe3bdbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.1/soapdeck-v1.1.1-linux-arm64.tar.gz"
      sha256 "4c214a08648af044d3a9013d4d93b77f94e142464fc0317f271ebceaa64932ad"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.1/soapdeck-v1.1.1-linux-amd64.tar.gz"
      sha256 "3da333e92c30c0f1ea2c54ddd49be3efe49afc420bf1178bdc19e14d8063f5bc"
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
