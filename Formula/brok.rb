class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license "MIT"

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.38.0/brok-macos-aarch64", using: :nounzip
      sha256 "4ac9e744abb8f27c093a392427660c265a3efb02757eac00187d62b0087be988"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.38.0/brok-macos-x86_64", using: :nounzip
      sha256 "1683c5d21cb06b23a7799eeda58ed062af8b6d1f1ce13f617101b5904ef2436b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.38.0/brok-linux-aarch64", using: :nounzip
      sha256 "a85132a06b426d3f3df7b833a98e488e8ac15b21fea1bab0aa55f29dfea1d412"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.38.0/brok-linux-x86_64", using: :nounzip
      sha256 "97177481a943b49dc07136f961e2b2565d50c9e0d6129ed5ff05a34ee21ebf38"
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
