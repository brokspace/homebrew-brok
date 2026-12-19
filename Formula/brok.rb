class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.36.0/brok-macos-aarch64", using: :nounzip
      sha256 "010f4e10c30bce4369bccd1caf311cbf2a5e105a6295c85b39d09d176e9667ec"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.36.0/brok-macos-x86_64", using: :nounzip
      sha256 "528ae4bb1bc02911f71994921a8d560f7a1003517834d0be61c80c1644770ed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.36.0/brok-linux-aarch64", using: :nounzip
      sha256 "d859cde003eccd9903368d6479270aca258e8847268ddbf0741af7fe5e8645b5"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.36.0/brok-linux-x86_64", using: :nounzip
      sha256 "18e7b8e02e2bfa5f3e0aafc6ff8c5c4f6c5665e6a36a0626e286036e5ce18dff"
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
