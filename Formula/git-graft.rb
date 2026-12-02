class GitGraft < Formula
  desc "Faster, lighter replacement for git worktree, built for coding agents"
  homepage "https://github.com/mprync/git-graft"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mprync/git-graft/releases/download/v0.4.0/git-graft-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "80c1446db7499f0f5f5869190cca77930ce4f5f158e6de783bf267e8f4988880"
    end
    on_intel do
      url "https://github.com/mprync/git-graft/releases/download/v0.4.0/git-graft-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "b571ef2cdd141382a0759fbefe3da14825b386b60ed155d5cd2b6f9458883067"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mprync/git-graft/releases/download/v0.4.0/git-graft-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59dd4a715581c9a9459608e8d2f12fb3a6c943e727c958c48d0809330c909203"
    end
    on_intel do
      url "https://github.com/mprync/git-graft/releases/download/v0.4.0/git-graft-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4c9081c5348d2609d9ada298fc518b5b699d3d302129366e57f8d59d1438bd4"
    end
  end

  # git-graft needs Git 2.46 or newer at runtime.
  depends_on "git"

  def install
    bin.install "git-graft"
    man1.install "git-graft.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-graft --version")
    # Git finds `git-graft` on PATH and runs it as `git graft`.
    ENV.prepend_path "PATH", bin
    assert_match version.to_s, shell_output("git graft --version")
  end
end
