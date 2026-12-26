class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.2/brok-agent-macos-aarch64", using: :nounzip
      sha256 "2ca4454c6dfeb75eb9d99c6a79eada955469d74efe865af7f8b342c9a56dd708"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.2/brok-agent-macos-x86_64", using: :nounzip
      sha256 "bd874fb5e698b372cdb0ff12e185e68ba051955d9e451560d155f35da344e4a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.2/brok-agent-linux-aarch64", using: :nounzip
      sha256 "f90bd2e0215d6d67d610433c008678c8b54089c3e7d67658d797bfe388a5ac6b"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.2/brok-agent-linux-x86_64", using: :nounzip
      sha256 "449bc1ed28be7285a53b15b62e4c37fecc05843babf1916e65a26618b69276af"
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
