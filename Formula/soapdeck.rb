class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.3/soapdeck-v1.0.3-darwin-arm64.tar.gz"
      sha256 "2f6bffe921c35ccc5d5a0077a6c89da683a6867a3bd90ee5a4622336279e852f"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.3/soapdeck-v1.0.3-darwin-amd64.tar.gz"
      sha256 "8520c64f70269bc88e4950d8567042f08b7188c6212fe1ed504d295b56f2bbfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.3/soapdeck-v1.0.3-linux-arm64.tar.gz"
      sha256 "836294116084364f0ea345cab8694193358cf9762843a17ba45d3acd7bcfb39e"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.3/soapdeck-v1.0.3-linux-amd64.tar.gz"
      sha256 "190673186da887d14fa25700f288074db6cd8854e1804aacf08d5875ebc0c20a"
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
