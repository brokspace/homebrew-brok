class BrokAgent < Formula
  desc "Default Brokspace agent and shard runtime"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.7.0/brok-agent-macos-aarch64", using: :nounzip
      sha256 "57297d6cd96de078e8c9de6cbebae1798b8fc1a551d5fabae3a994365c477bce"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.7.0/brok-agent-macos-x86_64", using: :nounzip
      sha256 "d4f43826c30c82339e28369618c5bc700361fb7adbf2f2d28139c60222a154a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.7.0/brok-agent-linux-aarch64", using: :nounzip
      sha256 "3d8f5e7a8c9804820e93f5771b362cd0d5eea372c8721e91a345f97cf149c8e4"
    end

    on_intel do
      url "https://github.com/brokspace/brok-agent/releases/download/v0.7.0/brok-agent-linux-x86_64", using: :nounzip
      sha256 "670326b07058b15507264c1aa41ca71c0740bba157444d0e3518b4d93303b687"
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
