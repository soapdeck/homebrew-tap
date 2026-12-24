class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.5/soapdeck-v1.0.5-darwin-arm64.tar.gz"
      sha256 "e8a3c511fdf03a40bddda728896326c21fd8ceeb635d878c204fdca2a8f8c096"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.5/soapdeck-v1.0.5-darwin-amd64.tar.gz"
      sha256 "a29b68cf25fa52d27b9022ec29bbb6f810306cf51e6e9a9e7b7b68775f4ffeab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.5/soapdeck-v1.0.5-linux-arm64.tar.gz"
      sha256 "4082debdbe85677e482d152c36944b9628982e942c6bac65cec5b5cbb9a2fbb2"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.5/soapdeck-v1.0.5-linux-amd64.tar.gz"
      sha256 "731e6b3ce3143ab9dfd86aa7d97e2eda5bd88e9ff9228b48ed66addb28c9256b"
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
