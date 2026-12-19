class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.14.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "62609636c852f8026bc96f60c5d80b3a2a0096675d60c47cee0a11bd7d8ea53b"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.14.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "6552c91c22dfaefaf142fefe4d22a87a514feae0232fdbf62000711e75acf3ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.14.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "8cb841ce9270fabcd79dc248e0f4da81d93c739e7d73204b267576bac63b42ac"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.14.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "f19155b42e0b3a55f7529ada0d35c597a202056fadc4f54b1619e93cec03b8e4"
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
