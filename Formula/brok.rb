class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.2/brok-macos-aarch64", using: :nounzip
      sha256 "4291ed880c33e2ae3c0874414e78dbfb7148f71ddf29b94a06ed0ddabbbc0ee2"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.2/brok-macos-x86_64", using: :nounzip
      sha256 "a11eca26429cc8cbb1e16db206d7b33a4e0c31533fc019dc8bfa9dd01366cc14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.2/brok-linux-aarch64", using: :nounzip
      sha256 "bbc837c3228cba0be0e1b0d927e085bc0c4ce2b2d576b1fc3d674be53713c4bb"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.2/brok-linux-x86_64", using: :nounzip
      sha256 "a95fb4b8f23d91de026eaf7ad04f35598ae60a6763ffd08022a83ecdbb650140"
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
