class Brok < Formula
  desc "Local-first developer workspace search and agents"
  homepage "https://brokspace.org"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "brokspace/brok/brok-agent"

  on_macos do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.25.0/brok-macos-aarch64", using: :nounzip
      sha256 "025ac32e80863f84efe70f7e0794dde5beac6385c0331bbce4cd9ef99dfb3807"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.25.0/brok-macos-x86_64", using: :nounzip
      sha256 "a15e78f1d80c88f9969f6028785223b67c219ab3526110498e8da53ce440db9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brokspace/brok/releases/download/v0.25.0/brok-linux-aarch64", using: :nounzip
      sha256 "879e2ecb69c152acb2c5710924d63d3197440305679f1e07057d4b453ce593d5"
    end

    on_intel do
      url "https://github.com/brokspace/brok/releases/download/v0.25.0/brok-linux-x86_64", using: :nounzip
      sha256 "9d76e43b37fda4e1eeaca3f97e487cfd91216ea3798be5334b5b9302a661af46"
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
