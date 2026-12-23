class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.0/brok-macos-aarch64", using: :nounzip
      sha256 "7c44f93fae7397921c333ad90c549ec96b2ee01b86734e2f950964e184e94236"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.0/brok-macos-x86_64", using: :nounzip
      sha256 "5c66e68ec2ed3bd77498a8b65b6b77c310683607fe8f4d2bea5de879ff773708"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.39.0/brok-linux-aarch64", using: :nounzip
      sha256 "518e024e17b95552c65a45bea9a9d47e58abb4a6da535c8c603b6c05552d650a"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.39.0/brok-linux-x86_64", using: :nounzip
      sha256 "6b9a381e910277da0f54d1dd11f4197e917836e33246643487a27df784d17cc9"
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
