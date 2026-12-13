class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.28.1/brok-macos-aarch64", using: :nounzip
      sha256 "ee84e2fcb5f0745c8c2be37eb8a1ed20758713a822709a20ef24e02e80d2721c"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.28.1/brok-macos-x86_64", using: :nounzip
      sha256 "750813a4366c9f603f7a294206540dd77f4b78b858ce95daab468d6e0a15c45c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.28.1/brok-linux-aarch64", using: :nounzip
      sha256 "680fee0a172fcd00f51a3e54916cafacdd4fb1d8b36420f81c8b3aa5fcf5b2c3"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.28.1/brok-linux-x86_64", using: :nounzip
      sha256 "ef0918f2547ef2b0e3d1affbd54d2685ee45c9b1a3b38e263ef5edd9c7040e58"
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
