class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.2/brok-agent-macos-aarch64", using: :nounzip
      sha256 "804ee6edfd7c9485ee7ddaaaa2ec5a1b9887575bda17485225253c5ffa896192"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.2/brok-agent-macos-x86_64", using: :nounzip
      sha256 "60a97435210dacecf3b2fa0cbfa0877250f9d07a5028917d9405f30e4ab030a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.2/brok-agent-linux-aarch64", using: :nounzip
      sha256 "ba9521861b6e4e680a642b346db3bec0936f11a14bb86c8a17d7bafed8bf6624"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.2/brok-agent-linux-x86_64", using: :nounzip
      sha256 "3a3222075ae6fee1a317e5e8274c379a6bc5d3847882d0ddd4766ceb47bbeb0c"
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
