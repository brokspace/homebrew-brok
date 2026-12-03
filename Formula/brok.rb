class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.0/brok-macos-aarch64", using: :nounzip
      sha256 "a0ab2bf60c1fade1e872fb39a9e65c38895e99eb6440a16f069edb27e9b3af1d"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.0/brok-macos-x86_64", using: :nounzip
      sha256 "a3a785978e882473b1d6f69663cb0ba049c312edc02569bc33511c729a0fec52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.0/brok-linux-aarch64", using: :nounzip
      sha256 "26540f1c1ef84a6aa2e41ca9237161df5f54d0011e71be791a667ae280425d6a"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.0/brok-linux-x86_64", using: :nounzip
      sha256 "2053c9a69840d9e52fb84a0a9471b7eb729f74a7f2cfdfc322c3daf813a5d453"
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
