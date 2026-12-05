class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.21.0/brok-macos-aarch64", using: :nounzip
      sha256 "da7140c94e56e10ab91b04a405023a122ed35e61fc34438703001f8d5f7154c8"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.21.0/brok-macos-x86_64", using: :nounzip
      sha256 "d81ce5f19a5253d06675b561c8e2c5275f56e0f10ac5725c85d21c641c2b45b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.21.0/brok-linux-aarch64", using: :nounzip
      sha256 "88e901870bbfd447d05b6801cfa0b9a5bfd2b608e4b4433547085e7b2a5d0a95"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.21.0/brok-linux-x86_64", using: :nounzip
      sha256 "91a4110708180cb2dde37dd775277ba473a6e47b378c58ff8eb6b9f24e849bc0"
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
