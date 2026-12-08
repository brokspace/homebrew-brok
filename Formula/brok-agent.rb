class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "3c056f04b8c915ad31650f5429ad2b5de07ab5461f7a1327d37fc8f2d6faa441"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "ead6bb3a881f490c9e8a4995ce2e4b4baded879ff71f4bc05c1b541cc3db39c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "4628b212cf72f68d9aeba3e1c74ff20e43ad54e3ab3e55cb45226eebd07b69dc"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "c8126994f517dd04f9c14fcb041b0a2262c2be02cc161dedc6e1b72e91e116bb"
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
