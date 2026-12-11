class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "9061330f51153498e2926f6d598611a133a7bfd30d92b735c3a4ba536a4be165"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "a55d831bb7a81b1531fd09e2c2e77fe5211afbe38bcadd3317015bc8c4c26a1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "d6d82f33f5f7462471ed48a6973dbcdfacfdce7b558430935402905ced904dbf"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.13.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "a04249cb21f12aa48cdef20f4faa31b76a0e446d2bfe5740b5fd78f1282b4245"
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
