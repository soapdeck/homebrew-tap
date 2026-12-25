class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.0/soapdeck-v1.1.0-darwin-arm64.tar.gz"
      sha256 "916b500e74ec67d5952ca1e46f31b2f45d7d5eb366360080903284cca604af94"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.0/soapdeck-v1.1.0-darwin-amd64.tar.gz"
      sha256 "b84ecd721259591c3182c58bb5378abffccb686df7ba42d89afb17693c2b7536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.0/soapdeck-v1.1.0-linux-arm64.tar.gz"
      sha256 "a390c8a98c8a2b5bbdaa23a1d700db6b718f582c0c86e5debd4232032d33f3fc"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.1.0/soapdeck-v1.1.0-linux-amd64.tar.gz"
      sha256 "dd5281c81a619a66d7c7e343eb091c96531b739d639a0b5e82287207dd37fd70"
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
