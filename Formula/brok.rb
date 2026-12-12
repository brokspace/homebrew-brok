class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.28.0/brok-macos-aarch64", using: :nounzip
      sha256 "3cd923288e3cc7f50d3b543cfe0b988b35fa1d5870262d9a11ec610e600150f2"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.28.0/brok-macos-x86_64", using: :nounzip
      sha256 "237193ba4996ec8306427494e3c99cc331934a1bc462330b63cd28ae14f0a705"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.28.0/brok-linux-aarch64", using: :nounzip
      sha256 "16391f9e25cc649af5e370b8ce4a2dd2f59abd1e11dd95ea7062ffb9cde569f8"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.28.0/brok-linux-x86_64", using: :nounzip
      sha256 "194675b0f4d92ae3f123ba1fc21c6affaf15239f701707297d4be764fcb2144a"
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
