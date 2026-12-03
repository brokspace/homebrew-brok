class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.8.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "c6426ccc2115518751f9b1ab61889988667d4ab02f8db6cacbe41ba3a58e036c"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.8.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "24e682f115b81505b4ca43686bd6ff942941b1bdf0f4c7690e5c62628957f08f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.8.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "a2f72eb3e6c19254630cd61597f5006ec08056a3b95e37345c1cbd74d1622d06"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.8.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "e97e9467f118080567251a2f03d886d5051cba04393a52cb6e7df6995231536c"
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
