class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.9/soapdeck-v1.0.9-darwin-arm64.tar.gz"
      sha256 "42452f23027659faa680bd1d4669b6deb5ea6315b3694e067519c4f53a8bccbe"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.9/soapdeck-v1.0.9-darwin-amd64.tar.gz"
      sha256 "a820a84638192c341055cd7fda2c7f1acb92614b62af2fbfe41642a6420952f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.9/soapdeck-v1.0.9-linux-arm64.tar.gz"
      sha256 "beab9f07bf6a310e1ce42b3d3190c401287e6b18cf2584e3c7d943fc93738044"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.9/soapdeck-v1.0.9-linux-amd64.tar.gz"
      sha256 "9985bd9b2e796759dc12d1f6b70393397a6951626cf4cdba55ac94a8c4c8b9e5"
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
