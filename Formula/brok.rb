class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.16.0/brok-macos-aarch64", using: :nounzip
      sha256 "61fd410816067690732c42a86d6234af7dead701919f967d118d7852f6950af5"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.16.0/brok-macos-x86_64", using: :nounzip
      sha256 "82573dc8620454b10dce1ff8678f8bc57380f67604730d19d7057eb5e9918974"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.16.0/brok-linux-aarch64", using: :nounzip
      sha256 "d63be7489bc54b80175b5bf68db929d740b8316329ddffd7b49537bf867f56f7"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.16.0/brok-linux-x86_64", using: :nounzip
      sha256 "91eae11219dc35aa8263ac55d5a292c79a1ea359bc0c4b66281d609b4a5ef282"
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
