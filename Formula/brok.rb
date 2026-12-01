class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.15.0/brok-macos-aarch64", using: :nounzip
      sha256 "9b216d44d935efc64671eb6c02a1e6e06c0f7d3a58396c9d0c8c23e7f4cc48c8"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.15.0/brok-macos-x86_64", using: :nounzip
      sha256 "6b8757accb58871af98e5f913a86d40cb2f21c19fd961e20fc81a3d990061ebc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.15.0/brok-linux-aarch64", using: :nounzip
      sha256 "42f3ed293675eacf2f596f9ed1f89aaf343f9c47907efbb4171d4cab54dde9ea"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.15.0/brok-linux-x86_64", using: :nounzip
      sha256 "1cd0fe3292ce149bff478fde0d17e227c62d8d00ad6af135899600434658cd68"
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
