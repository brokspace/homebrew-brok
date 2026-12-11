class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.27.0/brok-macos-aarch64", using: :nounzip
      sha256 "3c645ca7dc3bcbc8d86eaa54c03f18dc91036f4a8f8ad2819e1b92e8be87a82f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.27.0/brok-macos-x86_64", using: :nounzip
      sha256 "a6389761178db9043d7a6d83c1e01bd75516d5ecf2707ce5d488777f2059bca1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.27.0/brok-linux-aarch64", using: :nounzip
      sha256 "9a8f3146efacd3b8c68a70bf5917731d6303a4d18a566675a263eddc2bebb8b1"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.27.0/brok-linux-x86_64", using: :nounzip
      sha256 "a814f93a654e88f0af098432e9538aef7bfb9e68229b29d7f33caf9905066a0f"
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
