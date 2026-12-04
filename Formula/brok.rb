class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.2/brok-macos-aarch64", using: :nounzip
      sha256 "de26a76b2760bb2d904358a5996a9cd2e43bf7514f64429a6328c5f9e5c31ddc"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.2/brok-macos-x86_64", using: :nounzip
      sha256 "82ce392ef9c6871f73b26e20fcbdcea7d48373be1f757500122454350c7e5447"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.20.2/brok-linux-aarch64", using: :nounzip
      sha256 "35ced0454da6de12eee7a0243163d76080358139f1f4543820e20fa224c5ee61"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.20.2/brok-linux-x86_64", using: :nounzip
      sha256 "b26c81ed74c92c90808933ad7d3b45ccd9ef8d46011983b63fb49ee81aaa2c33"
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
