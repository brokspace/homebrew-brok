class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.12.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "519ddc4bb42affecef4111e264411a3e27ad53c9f172d58644e0083361c4b15d"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.12.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "47d3123cfadafd78a911c1bbadd58c2827ed549b52ee4dbf8b230c82307ffa6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.12.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "a9f06dff6567a2415e3115862516afe594bee658536c53e6faadf2f87851a9c4"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.12.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "dcd89c598ebc2558de6524aea3573f84e77926d6d0e390f1c25eab59ff2e2adf"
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
