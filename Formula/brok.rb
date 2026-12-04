class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.1/brok-macos-aarch64", using: :nounzip
      sha256 "b0d6001230655b7b7403cf1be977389a4974b8bcf98a10eff653feb30000559a"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.1/brok-macos-x86_64", using: :nounzip
      sha256 "18599dc6543d6b10da26cd21ff1e5fcd71774563bc9ba7d12328afaac0593c81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.1/brok-linux-aarch64", using: :nounzip
      sha256 "05ff963a7cf0e8d3b6543c57e6f5728f8665f22c1735c0afbc99b9f5be5fc39f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.1/brok-linux-x86_64", using: :nounzip
      sha256 "af5a72947da207c87871cc92ee94de27898b09d377652ca42ea318661025e154"
    end
  end

  def install
    candidates = Dir.glob("brok-*").select { |path| File.file?(path) }
    odie "Expected one downloaded brok executable, found #{candidates.length}" if candidates.length != 1
    bin.install candidates.first => "brok"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brok --version")
  end
end
