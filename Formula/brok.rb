class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.19.0/brok-macos-aarch64", using: :nounzip
      sha256 "ff1ebadcb486da39908656618ceffd4ccffff62a3ad951f15e6ef2e784e4d524"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.19.0/brok-macos-x86_64", using: :nounzip
      sha256 "e27edb56831f19142d04e1ae99f0934e01fa079d6654b1832cf33ed345edf353"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.19.0/brok-linux-aarch64", using: :nounzip
      sha256 "00fb23e0fd137d54dfecd5062a7e27a7d3b99685ad2fcc3749e7eb4cd74ad2db"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.19.0/brok-linux-x86_64", using: :nounzip
      sha256 "e9816fc833497ebb17c26940adff45c2d1f0d62f814fad8e00874946eaf6e90d"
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
