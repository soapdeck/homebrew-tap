class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.7/soapdeck-v1.0.7-darwin-arm64.tar.gz"
      sha256 "c1a1fc6652a6d55706b571e3020e0896a690595e0b6360d5a9b8d2a31ea751d5"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.7/soapdeck-v1.0.7-darwin-amd64.tar.gz"
      sha256 "4f1f94771c4091e95f01d1af80d30e0f144924859d905a7f209cd0b5ee54d19a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.7/soapdeck-v1.0.7-linux-arm64.tar.gz"
      sha256 "3911d5b1469c49be711cf379263d5be2d3ac3e27a2afcaef82faf47b302ffd87"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.7/soapdeck-v1.0.7-linux-amd64.tar.gz"
      sha256 "2a3e54ec3ed7e78f6aedd76b659b9e2fcc2a035cd05bbe7d48e344f548053839"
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
