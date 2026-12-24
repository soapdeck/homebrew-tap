class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.6/soapdeck-v1.0.6-darwin-arm64.tar.gz"
      sha256 "1c1e59b9016b98916a1e1479fefb8cd1dd27011d27ca6e8a4c5fdd53834ea34b"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.6/soapdeck-v1.0.6-darwin-amd64.tar.gz"
      sha256 "91e94eb0c0c5620e402ae7fb73cca55c88dca23f9973cd6f0567c057a9bb1a30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.6/soapdeck-v1.0.6-linux-arm64.tar.gz"
      sha256 "de9eed61a3860f870d1845cb6ab858b922a9ef314d8c3bddc5b9437dfdbc8ec7"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.6/soapdeck-v1.0.6-linux-amd64.tar.gz"
      sha256 "826b5bf601c571c4d66c1fa1a103b8f6b79c24e76f4ac35e2438de826015c412"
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
