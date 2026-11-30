class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.14.1/brok-macos-aarch64", using: :nounzip
      sha256 "5e137fea51dde6688ad609ee66bcc7793910449c0340a35688c890c2bbe4bbc0"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.14.1/brok-macos-x86_64", using: :nounzip
      sha256 "c275a4ab0a15601183e974a29559cceb53b514525b1f6191f0848d9283ea2d30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.14.1/brok-linux-aarch64", using: :nounzip
      sha256 "d9d19689921606ecbc6f0678d8a6d481a45a1fc529150b5aa1d3d8442547dbe5"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.14.1/brok-linux-x86_64", using: :nounzip
      sha256 "eedb737d80d988e938bc4a71b08821609f3f81ff58327e8bcc43e42fb6f45462"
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
