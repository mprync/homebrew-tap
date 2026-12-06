class GitGraft < Formula
  desc "Faster, lighter replacement for git worktree, built for coding agents"
  homepage "https://github.com/mprync/git-graft"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mprync/git-graft/releases/download/v0.5.0/git-graft-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9a2cbdeca594e91b6ff6db3d50af4447179f009dcfee0a1c08e8f99a5746ffe5"
    end
    on_intel do
      url "https://github.com/mprync/git-graft/releases/download/v0.5.0/git-graft-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "a966562c3c413dda769d848fd022e8a4b04d3711416f86a43ac629baf10eb7b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mprync/git-graft/releases/download/v0.5.0/git-graft-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cf917e565a9ec6f967c7a5b0cf191b3936de4bc1463120f05578b8c8a57b18cc"
    end
    on_intel do
      url "https://github.com/mprync/git-graft/releases/download/v0.5.0/git-graft-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28bdc0ae76f245c8dbcd3bfe9442a7c15ece0e4df6932acf804dd653f1ad7cc8"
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
