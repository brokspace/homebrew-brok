class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.26.0/brok-macos-aarch64", using: :nounzip
      sha256 "5329908771845b54b11853cf3ae6ccef442b0c1a33ba151b26ed0dc491ac4c3d"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.26.0/brok-macos-x86_64", using: :nounzip
      sha256 "2598911082afc5af88e182005c6a65bc11e8e2da30dabe6f465e1a2590cbec95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.26.0/brok-linux-aarch64", using: :nounzip
      sha256 "9cd911679b09ea7b6cddcce49bf4c347b083dd1dae3d6b694b94c594395aae01"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.26.0/brok-linux-x86_64", using: :nounzip
      sha256 "5090204c572d891ddbc37e0ea88b04f5d940c72f56331c51a3b8616ce2983719"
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
