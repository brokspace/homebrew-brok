class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.2/brok-macos-aarch64", using: :nounzip
      sha256 "ddbd30d83cd3b69549b040a19dd6825f96a7956223e86954d0a08acfbccac58b"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.2/brok-macos-x86_64", using: :nounzip
      sha256 "f03f99b55755548848ddbcf602ef5de07c5cac05538246ed79b15f4e9229c7b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.13.2/brok-linux-aarch64", using: :nounzip
      sha256 "7d51346ac8453096d30674be04c8f5e0efbef23deff80150e94657829c651754"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.13.2/brok-linux-x86_64", using: :nounzip
      sha256 "aa3270cc695f9c55d7acbffcf91ae65054bc699588770acf1c6fb1e36d634f4b"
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
