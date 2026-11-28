class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.5.3/brok-agent-macos-aarch64", using: :nounzip
      sha256 "d21eb3ada3582d59e6e0745ed04a62f5df40fa9e83a6f4b8a4caf2efc9f029ad"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.5.3/brok-agent-macos-x86_64", using: :nounzip
      sha256 "3c8024089fcdde82aa9cfb7feedb5b3067e3486bddca09adac985758e41f1e8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.5.3/brok-agent-linux-aarch64", using: :nounzip
      sha256 "7822fa053c0761e6e15b10e427bf8ab43e38a991e3a4cd46851db2cd16674059"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.5.3/brok-agent-linux-x86_64", using: :nounzip
      sha256 "5e7bc6e3015617370b39c399ebfbfafebb8ae03a245a4b9239917c35d507ae08"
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
