class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "ce971443d9ffe71f9c13e3cb22654969929e3eb17752f85205263e31c34f1cba"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "8e50639a0c5215b9f5f05c76900c9ed4e292d12547e2b7983b4f70982320a238"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "2fba6ab88992354afe2b0ee25f4b67e8b59a89f821153be118fa887011735c2e"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "0b1aa91b2bc03bb90e27559c2428ca77fcac6835b7ca7b62d655da238e6b4ec7"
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
