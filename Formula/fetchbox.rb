class Fetchbox < Formula
  desc "IMAP attachment fetcher that uploads to WebDAV (Nextcloud)"
  homepage "https://github.com/jchonig/docker-fetchbox"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jchonig/docker-fetchbox/releases/download/v0.5.0/fetchbox-darwin-arm64.tar.gz"
      sha256 "b27a958a3ec00ae2fd7dac3029b3c710fbb1deb90231cbfccb91ff02a312e534"
    end
    on_intel do
      url "https://github.com/jchonig/docker-fetchbox/releases/download/v0.5.0/fetchbox-darwin-amd64.tar.gz"
      sha256 "5129785c7b2a33975273b27c907f44d63000fc6b48da05f958a21d69bdaa9a3b"
    end
  end

  def install
    bin.install "fetchbox"
  end

  service do
    run [opt_bin/"fetchbox", "--daemon"]
    keep_alive true
    log_path var/"log/fetchbox.log"
    error_log_path var/"log/fetchbox.log"
  end

  def caveats
    <<~EOS
      Configuration: ~/.config/fetchbox.yml

      Credentials are stored in the macOS Keychain. Run once interactively
      to populate them before starting the service:
        fetchbox --list-folders
        brew services start fetchbox
    EOS
  end

  test do
    assert_match "Usage", shell_output("#{bin}/fetchbox --help 2>&1")
    assert_match version.to_s, shell_output("#{bin}/fetchbox --version")
  end
end
