class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.1/brok-agent-macos-aarch64", using: :nounzip
      sha256 "ef78e4ba86172ef89a1616aff314887038c1b6a084dfe68595e8349bae1e241f"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.1/brok-agent-macos-x86_64", using: :nounzip
      sha256 "bec7f179694c0bce60c43f7db3e5d75e070b3bc01318a1cb6bc83c3f7a28d885"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.1/brok-agent-linux-aarch64", using: :nounzip
      sha256 "9a442145979573a07096eac8f2b1d13fd264597e7d1c9c202882418e31e06575"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.1/brok-agent-linux-x86_64", using: :nounzip
      sha256 "462bb1b7b1514958a474f525c958ea0f1d13bcb89f0d64177718ba87e6c3430d"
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
