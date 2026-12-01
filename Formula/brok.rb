class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.17.0/brok-macos-aarch64", using: :nounzip
      sha256 "353d0ed0f055b2fee0095d4c03d6d062761cc74ad93de18736f1975e1b1a5ca6"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.17.0/brok-macos-x86_64", using: :nounzip
      sha256 "d93f06f78f52792f6f141a9ce3eb5a3bf8a7ac766127fbb0c0d746b73c366fd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.17.0/brok-linux-aarch64", using: :nounzip
      sha256 "9e3bf8325b128881b48c92b5a02d90071b8868cb857fb5e167203bbea1ba6fce"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.17.0/brok-linux-x86_64", using: :nounzip
      sha256 "225145eb841e61653d884c33e5e76fe2d423b02795f23a30d8bc00ba2cbd60a5"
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
