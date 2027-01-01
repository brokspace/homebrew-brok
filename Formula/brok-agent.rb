class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.3/brok-agent-macos-aarch64", using: :nounzip
      sha256 "ee2f24b586ab94387f51fabb3bd8b144e5f30cf68f0cd46e9ef4add4adba767b"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.3/brok-agent-macos-x86_64", using: :nounzip
      sha256 "915800dc92bb5936e72d99b49277216954afc48339eb76589ca28ae7ff6fd274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.3/brok-agent-linux-aarch64", using: :nounzip
      sha256 "901eea1abc735b275044ec35005568f99b7d604999c020277e0084a4958b8d1e"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.3/brok-agent-linux-x86_64", using: :nounzip
      sha256 "dcdf18bc6e4612a30c57999c80648a54b0361f51c6416144af5d657737cf7249"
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
