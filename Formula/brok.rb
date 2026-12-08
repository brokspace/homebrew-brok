class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.23.0/brok-macos-aarch64", using: :nounzip
      sha256 "83372b84b2784380e8da278be374149f7783e4fcb138a21f3cee4e404e24f22b"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.23.0/brok-macos-x86_64", using: :nounzip
      sha256 "92b491795ebc7dbac6f9f9b7c50cd91bbff998becd9939e8e80d86db79aada9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.23.0/brok-linux-aarch64", using: :nounzip
      sha256 "83adc9e77177653b5fdc3e7e2e91ba7403395e4ac4e47c4cdf5b4b34cad44792"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.23.0/brok-linux-x86_64", using: :nounzip
      sha256 "6b01d76aa7c52fa225c85c8fb46b5f10de91e5962a27b8acce4e371f9442d3cb"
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
