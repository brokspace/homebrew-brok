class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.22.0/brok-macos-aarch64", using: :nounzip
      sha256 "b55846f38aac24b05359c228398975a98b6fe2eaf281918428fa7fbac0639c76"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.22.0/brok-macos-x86_64", using: :nounzip
      sha256 "ccadd7abbec9e6b9cac62f47e40827e76ae2e374f11b8acf03149b0e2e40a708"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.22.0/brok-linux-aarch64", using: :nounzip
      sha256 "e4cc3f7cae5edfb22dbc6314b06c0fa219054824b181897f3290d6c4cc69e94f"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.22.0/brok-linux-x86_64", using: :nounzip
      sha256 "87f45e696cef87db69bcacbab65e9d7b8bf275f191f06916eea92c14b42d113c"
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
