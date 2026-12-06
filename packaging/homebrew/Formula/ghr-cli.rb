class GhrCli < Formula
  desc "Fast terminal workspace for GitHub pull requests, issues, and notifications"
  homepage "https://github.com/chenyukang/ghr"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/chenyukang/ghr/releases/download/v0.9.2/ghr-v0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "6a27cfdfe423d94ba8486d7b530d3fb226a72887df64802aad1bc9cf6b272864"
    end

    on_intel do
      url "https://github.com/chenyukang/ghr/releases/download/v0.9.2/ghr-v0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "608346b87592780b143cfe64d0dbe18b6d80d019a4fc46e864e222700493f85e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chenyukang/ghr/releases/download/v0.9.2/ghr-v0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "262414e378ab3098557257f54007d7f45bc195c75472a6ebd79b8ee5604f2b4c"
    end

    on_intel do
      url "https://github.com/chenyukang/ghr/releases/download/v0.9.2/ghr-v0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cc637bfaad4d16f8976ff1d5ca8e4bd530ba2bad0c02fe5462173e4fce20ec8"
    end
  end

  def install
    bin.install "ghr"
  end

  def caveats
    "Set GHR_GITHUB_TOKEN environment variable, or run `gh auth login`, before starting ghr."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ghr --version")
  end
end
