class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.37.0/brok-macos-aarch64", using: :nounzip
      sha256 "80f0824388ed2abf07a87c0245f4cf81c648041f14511ff05f46c92c2d593bf1"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.37.0/brok-macos-x86_64", using: :nounzip
      sha256 "9e8d84b7e2f685ef05448ceb49a9cd4c1609310e466fe4deff7682becd27ba6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.37.0/brok-linux-aarch64", using: :nounzip
      sha256 "5ac7bb449277239284a4a08afbc22102dbd97a9b0c5d8a75ea45ade94c713885"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.37.0/brok-linux-x86_64", using: :nounzip
      sha256 "9f450f24ddb6b61e81fb8de6c396e48f8dfec1b6047ff4435e36153fc341a359"
    end
  end

  def install
    candidates = Dir.glob("brok-*").select { |path| File.file?(path) }
    odie "Expected one downloaded brok executable, found #{candidates.length}" if candidates.length != 1
    bin.install candidates.first => "brok"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brok --version")
  end
end
