class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.14.0/brok-macos-aarch64", using: :nounzip
      sha256 "0c3fe2c32fc2713d829c95caa0cf3831b2ea76a465be4162f09d61a3061cf98b"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.14.0/brok-macos-x86_64", using: :nounzip
      sha256 "8f0906a072274cf20bf32bcad1c3b10ff089faf30b91bc7476cbb6f554b570f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.14.0/brok-linux-aarch64", using: :nounzip
      sha256 "db846cb71b6ec4c1aea26caeca9eb0c0f47fb022b8070e90258e986bd757c76e"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.14.0/brok-linux-x86_64", using: :nounzip
      sha256 "37a2971dcf0a5935660b0c54129f0f7ef1fff160896a7961aa9d4c7ae95546ad"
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
