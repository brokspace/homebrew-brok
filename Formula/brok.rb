class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.18.0/brok-macos-aarch64", using: :nounzip
      sha256 "f574db4364ab8bc9e5bb878d671081c215aae2e10ecdd1f0cae51b8aca9169f0"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.18.0/brok-macos-x86_64", using: :nounzip
      sha256 "378e62b02c1314b5184d431b11e25e56367a2d32fa06cc57584b2da01cc3c394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.18.0/brok-linux-aarch64", using: :nounzip
      sha256 "70baaaa8611a6ac03b1870e1eb593bd1e734afd1203158d314ca68184dfbee2b"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.18.0/brok-linux-x86_64", using: :nounzip
      sha256 "511566dc0d977cf4b2a1377af75ccb9343aff239ebcd0eea1784a26e29cdf5a8"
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
