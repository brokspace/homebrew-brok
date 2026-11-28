class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.3/brok-macos-aarch64", using: :nounzip
      sha256 "11a2ff820b2b5ac35ef788e73b52fb5b20521090af85fd18b631a1bd3c858288"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.3/brok-macos-x86_64", using: :nounzip
      sha256 "acb978aa096c298c263ab1631ded8849e4274bef6a42b4f9c20e677d3d2c1fab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.3/brok-linux-aarch64", using: :nounzip
      sha256 "2863b56d1880f97b10d4f5688b62803be45ceefddafe4193a429d2fee17d250e"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.3/brok-linux-x86_64", using: :nounzip
      sha256 "7ac765ac9d73d1c393da898dddcb5298c5fe2c719b72243313ca3975ecd19478"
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
