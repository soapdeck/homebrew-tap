class Soapdeck < Formula
  desc "Desktop client for testing SOAP web services, with WS-Security and mTLS"
  homepage "https://soapdeck.dev"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.1/soapdeck-v1.0.1-darwin-arm64.tar.gz"
      sha256 "9bf4af3cf4dd2b383ad6de9a5888a8478e59e393cb80d8fc050644e80dad624c"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.1/soapdeck-v1.0.1-darwin-amd64.tar.gz"
      sha256 "36b17a74bde3aa467a783f022d152e81dcbb6ecbeef2958aa17d4d5f810edb80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.1/soapdeck-v1.0.1-linux-arm64.tar.gz"
      sha256 "ed97a57f91a100395fff1442cc2f46106710e19abb2bfdc02952bbb15c76cb55"
    end
    on_intel do
      url "https://github.com/soapdeck/soapdeck/releases/download/v1.0.1/soapdeck-v1.0.1-linux-amd64.tar.gz"
      sha256 "8871b6b5ed147334920ec056ad26709b53322731e38d72d1ad398c251e103e2a"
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
