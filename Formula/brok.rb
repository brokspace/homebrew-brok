class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.24.0/brok-macos-aarch64", using: :nounzip
      sha256 "84cce7dea5f26b6209f5f5692896fde73a46d100e029008f645dac80d466c57b"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.24.0/brok-macos-x86_64", using: :nounzip
      sha256 "3769123ea2b65fcd39c3f196e6bd6001e5717f352a0752f323e5dadf354b682c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.24.0/brok-linux-aarch64", using: :nounzip
      sha256 "22624c4af57dd18111de56a5a4447386fcb32a3943a58b903185291c86b2bbf9"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.24.0/brok-linux-x86_64", using: :nounzip
      sha256 "91441f597cfccae0182db0d607019f1126e1e9eee96c9d644cd7fe2fba58cd67"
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
