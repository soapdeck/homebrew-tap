class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.4/soapdeck-v1.0.4-darwin-arm64.tar.gz"
      sha256 "2f8650376fe5b12c1137145b73b2c51c098bd94bfa13fcda7681502ea6a5fa34"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.4/soapdeck-v1.0.4-darwin-amd64.tar.gz"
      sha256 "1a5dfd043bb25ccd7420da78f09ada7070333a208b6c4399475dc0f44a17fd92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.4/soapdeck-v1.0.4-linux-arm64.tar.gz"
      sha256 "2e93172024ad8308c3d7a1ced193a862e441c875d7e8242ff53c009d5ec06da7"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.4/soapdeck-v1.0.4-linux-amd64.tar.gz"
      sha256 "1e98261086347252dd8d1d3a23e301e31c73e4571caac2be4ece09a11564d5da"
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
