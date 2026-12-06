class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.10.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "7e7643e932178e4009670c6731983aede19606a56a97d412c850285a6a734b18"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.10.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "afcd92aa126a003e53c78d1cb052b8532a75ab368b9aa6978f32935827b1d5aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.10.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "8d41660cb0ba5c64899b74d0881581a62588fb2c1a7aeb04cdc75102673755cc"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.10.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "99ddc9b972d962c5a38cb19525d276469ec97f5ccc331e2b7d2e9b09c3f8eabd"
    end
  end

  def install
    candidates = Dir.glob("brok-agent-*").select { |path| File.file?(path) }
    odie "Expected one downloaded brok-agent executable, found #{candidates.length}" if candidates.length != 1
    bin.install candidates.first => "brok-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brok-agent --version")
  end
end
