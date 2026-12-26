class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.1/brok-macos-aarch64", using: :nounzip
      sha256 "c99d9fe1874574963945c091f6623266e89342d9412bcd5632427344dc756006"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.1/brok-macos-x86_64", using: :nounzip
      sha256 "8b524baca3c74f6bade42460aafa7940c26eb0dd1ada01f40687713fe49e0a63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.1/brok-linux-aarch64", using: :nounzip
      sha256 "024668586a1a7197050ede2f7ab08aa00856f264d4821080c45f7c8011749d28"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.1/brok-linux-x86_64", using: :nounzip
      sha256 "94cc6723a49f3b54593da8c78d0df03217271e19ed9b60469a95c6803892ad0b"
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
