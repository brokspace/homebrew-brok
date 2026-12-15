class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.30.0/brok-macos-aarch64", using: :nounzip
      sha256 "bc079ac4249314a5c723f5ff2929097d8a733ee996cead9bebaad8aace978f1f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.30.0/brok-macos-x86_64", using: :nounzip
      sha256 "b47a89c2c78e7ebe5360da2adf08dec0bee08be6b4a045da5db2ec557bb1bebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.30.0/brok-linux-aarch64", using: :nounzip
      sha256 "072dcd40e9cd024c0d1b40c52f9e45cc57c5e1e8b13aaf2f0a193542d35deb75"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.30.0/brok-linux-x86_64", using: :nounzip
      sha256 "79b2734eee22b3effaffecaeeaafb06490b111695eff126c29546c461edf42f4"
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
