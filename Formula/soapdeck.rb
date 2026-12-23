class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.2/soapdeck-v1.0.2-darwin-arm64.tar.gz"
      sha256 "97644b06ff84effa88fbe9f99bd09f9d29abd9adfdec7a7d74b7e04715fa25b9"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.2/soapdeck-v1.0.2-darwin-amd64.tar.gz"
      sha256 "6f113525759d7b75b6fc28468b15e9792904028592abe35a05b785a18f167db7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.2/soapdeck-v1.0.2-linux-arm64.tar.gz"
      sha256 "bbc9da4591df9c82e67dc164faf3301e5c380973bc4f4d6dcf03230bba56e87d"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.2/soapdeck-v1.0.2-linux-amd64.tar.gz"
      sha256 "5a54557f1247a566b6905a9226358023dfa5b6d636986a4d9c67fdb1fa5cb5c2"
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
