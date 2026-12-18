class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.34.0/brok-macos-aarch64", using: :nounzip
      sha256 "31152d248eaf5d3b946aaceb734e0166e7b3b93c702e657a7e1fe1545799898f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.34.0/brok-macos-x86_64", using: :nounzip
      sha256 "ec4034f62ffeaeb299c680f85f1cbc96581f01c9357fe9825f452a5285c3fc36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.34.0/brok-linux-aarch64", using: :nounzip
      sha256 "773eac083e64f9564a1e3c565900237091226c54e733a89cb87a9585fc75ff66"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.34.0/brok-linux-x86_64", using: :nounzip
      sha256 "f5cc0d48a0925d3c9af3311914f0b915b812b7145bfda5baa3aa2ba8efa7963f"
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
