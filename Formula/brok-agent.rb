class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.6.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "2f705aeaa9fcadca0853211b72618c4eed7300f964132b9acc43666934be904e"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.6.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "a85d9c45ea4bc4e12a1ae7e9f64ddbef192a61fff1c98a1d6459b88f5260f53d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.6.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "4ef7eb63ef093b23967cde32ebe601e72c8b29d35acb7846023b9cc2d84f88b7"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.6.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "af87d34f048e44703778ba58169b79c54e009c4903842fc08a15682c6c2338af"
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
