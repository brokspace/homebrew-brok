class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.1/brok-agent-macos-aarch64", using: :nounzip
      sha256 "63db9338baeea799f8ce4bc04c44943ee8e76e1eada4d0219dfd9e2b32eca7b8"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.1/brok-agent-macos-x86_64", using: :nounzip
      sha256 "0197eac3f56f91744830493afdc72c5b7105749ad1eea48da1fd53e5b67cdc93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.1/brok-agent-linux-aarch64", using: :nounzip
      sha256 "ca3df8834bdb8b60f7d3b29d09c7365e6ffeeac5ee9c0451bbac9d7b41334860"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.11.1/brok-agent-linux-x86_64", using: :nounzip
      sha256 "86f3e85232c811d3f09b9ac93441f8708770a3c9dd97f9a17d34c1898fb0d6b1"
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
