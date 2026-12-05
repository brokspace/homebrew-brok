class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.9.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "146d97471e47d2a511b7094a7d29249dfe955364271e692c34ae90829f946af7"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.9.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "f04b6d486775f0549365f4d11ede56eec6aaafc9c446805383fab6441bd7ebf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.9.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "85027ca922650735423528c7c4bd1130a1b8a769b4a79529de78f19405d131b8"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.9.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "ad7b93db857d52a0d08f934ba24bc9fc2b96402c2b333d5c029062a9b15a0c06"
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
