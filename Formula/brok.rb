class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.5/brok-macos-aarch64", using: :nounzip
      sha256 "6ae1a3741ff2079fad29968caced9327ab6d20455cd7e873d4fd4801d6a7aa8e"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.5/brok-macos-x86_64", using: :nounzip
      sha256 "bc4c9a5466accd84929683b3c03aae4494c756ad578e2838b02474f30c521ce2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.5/brok-linux-aarch64", using: :nounzip
      sha256 "d45cabe54cb1a45a6fd1cb079b15645d0ae6c691387c1a3198d36e187916ced3"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.5/brok-linux-x86_64", using: :nounzip
      sha256 "8a3bf7d1514b31f4ef152f55097b17069e11e027a0b95fd4683792b13d5971cb"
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
