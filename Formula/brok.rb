class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.29.0/brok-macos-aarch64", using: :nounzip
      sha256 "0a32ec7a85b2d96305f9d37726db010ed2b775efbaf457b493d407cb9e243d00"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.29.0/brok-macos-x86_64", using: :nounzip
      sha256 "9ecb1902d3f50386cd2cac9caaec6412ffde768099a8cb4ce57e5faddf213466"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.29.0/brok-linux-aarch64", using: :nounzip
      sha256 "1c6596648d6f87cb10f330d95743e0ab6d11d7d3be8da384c404ce035ab81e27"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.29.0/brok-linux-x86_64", using: :nounzip
      sha256 "75d0baf236c40fce5451320e4eb096862e72073b2c00c9daba42dfc1cfa77219"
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
