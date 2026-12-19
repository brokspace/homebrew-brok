class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.35.1/brok-macos-aarch64", using: :nounzip
      sha256 "8357b3b3e5b1ec4e02a22a7bf0093ebd2df7876b23e79660fd727391ab2de75f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.35.1/brok-macos-x86_64", using: :nounzip
      sha256 "b90ab23e45efe9f7da0e071a0be4e5effe9d40e8e22230f2218b6c1c54f22ae0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.35.1/brok-linux-aarch64", using: :nounzip
      sha256 "4eff8d214781fe46210f06f21b88322ac52de72d58d0ffa9af41fbc0e853e436"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.35.1/brok-linux-x86_64", using: :nounzip
      sha256 "73e429e5a6b4af22a160a07b131ca80d72412c84483548d15af6f5264c94b31d"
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
