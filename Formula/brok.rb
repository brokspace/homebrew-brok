class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.38.1/brok-macos-aarch64", using: :nounzip
      sha256 "dc98d77fe9313903b0ff52f4730c71f1ec5f8e37e57399fe12d920c716d59a77"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.38.1/brok-macos-x86_64", using: :nounzip
      sha256 "30e86cbb0ef137c66a221cdb461c808eee579faf2ee9e7b7deb6eb67662b5a13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.38.1/brok-linux-aarch64", using: :nounzip
      sha256 "e844c0cdbbd9e85da2c89e245de2d0ce51076cc90fb433fea764a154e7789532"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.38.1/brok-linux-x86_64", using: :nounzip
      sha256 "9fdd19a94c403f2e2cd9ea5bb50d7a3a6a8a5dfd85395c62b9d30646a7e6a25f"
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
