class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.35.0/brok-macos-aarch64", using: :nounzip
      sha256 "1e4eb300234d00713cca8b2882a36a85d2998a51edf9f3c4321f74d9fc9db13a"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.35.0/brok-macos-x86_64", using: :nounzip
      sha256 "a369a507b44731452aedeb2e5334c100b8596923310260fef6c750fdf8dd42c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.35.0/brok-linux-aarch64", using: :nounzip
      sha256 "0b106854fe96d2cf4873e2463faa60ac6ff624b787b9809c8302d5568dfb7907"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.35.0/brok-linux-x86_64", using: :nounzip
      sha256 "817c4cdc1c4a5cdb821013ff99fda8750d0adb5d148d5d442555424459ad6b98"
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
