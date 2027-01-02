class RbScrobbler < Formula
  desc "Minimal Rockbox Last.fm Scrobbler (.scrobbler.log files)"
  homepage "https://github.com/jeselnik/rb-scrobbler"
  license "GPL-3.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jeselnik/rb-scrobbler/releases/download/v2.4.1/rb-scrobbler-darwin-arm64"
      sha256 "a0f25b4b0b199b4a7645d1c03be44a1c4ce73217468295243cad56dd6c0c5251"
    else
      url "https://github.com/jeselnik/rb-scrobbler/releases/download/v2.4.1/rb-scrobbler-darwin-amd64"
      sha256 "60294862855c7925e9b835d28c6545b95706fd155df6eaa55a176b86cdf91e9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jeselnik/rb-scrobbler/releases/download/v2.4.1/rb-scrobbler-linux-arm64"
      sha256 "14239efbbf1edc39ee2db92b7f8aaec403cc00be45b717d581ae60c8163550ce"
    else
      url "https://github.com/jeselnik/rb-scrobbler/releases/download/v2.4.1/rb-scrobbler-linux-amd64"
      sha256 "0d9f018f925cada00a6022ca5dfe9c372ba3394745d4ec0db7cb8cd98288d009"
    end
  end

  def install
    bin_name = if OS.mac?
      "rb-scrobbler-darwin-#{Hardware::CPU.arm? ? 'arm64' : 'amd64'}"
    elsif OS.linux?
      "rb-scrobbler-linux-#{Hardware::CPU.arm? ? 'arm64' : 'amd64'}"
    end
    bin.install bin_name => "rb-scrobbler"
  end

  test do
    system "#{bin}/rb-scrobbler", "-help"
  end
end
