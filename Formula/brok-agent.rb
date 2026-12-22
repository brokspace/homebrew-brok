class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.1/brok-agent-macos-aarch64", using: :nounzip
      sha256 "2cbcfc731164068aab97d3b7be0d03e19c8b501a46fdc1db3713c14d6f0df5cd"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.1/brok-agent-macos-x86_64", using: :nounzip
      sha256 "872039db3b48e9bba5e1e1e33779f308a0002a4b37d32a830282760278c4435d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.1/brok-agent-linux-aarch64", using: :nounzip
      sha256 "4a6f87afb3fb93ac639cae455f977524028696119f36cf96150de41679b60d5d"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.15.1/brok-agent-linux-x86_64", using: :nounzip
      sha256 "5b124f50af0a6ceac2c4e5d110d8458b3bc3c049f79dec39e64a958ef4eeb8e5"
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
