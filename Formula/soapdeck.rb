class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.0/soapdeck-v1.0.0-darwin-arm64.tar.gz"
      sha256 "d5184fcc7386da4348f4e7d15ca568c2be025b01639fe350f180db8d6f2712a5"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.0/soapdeck-v1.0.0-darwin-amd64.tar.gz"
      sha256 "f56471a89eacbb0457882dc40016d87d5acac77f61a795841bf17b06232a9679"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.0/soapdeck-v1.0.0-linux-arm64.tar.gz"
      sha256 "6c68c3d03323bce174f9328a1c50e44d6fb0d36f9e8d2dfb8c4eeea938e4d54e"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.0/soapdeck-v1.0.0-linux-amd64.tar.gz"
      sha256 "3001ae489f81f4bfd483be0d446874a19e31469d5a58085bd7eb94b86e4a05a1"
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
