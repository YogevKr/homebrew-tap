class AgentHistory < Formula
  desc "Search Claude Code, Codex CLI, Pi, and Antigravity CLI sessions"
  homepage "https://github.com/YogevKr/agent-history"
  version "0.1.15"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/YogevKr/agent-history/releases/download/v0.1.15/agent-history-v0.1.15-darwin-arm64.tar.gz"
    sha256 "88ab99e93d6fae4731fb17bb73d4f458d63fe3784efc3aa6deb0fac1328cda0f"
  else
    url "https://github.com/YogevKr/agent-history/archive/refs/tags/v0.1.15.tar.gz"
    sha256 "36c9060295068cb30880aadc419a9d21da8b9a572dc4006878ffd468ffd815bb"
  end

  depends_on "rust" => :build if OS.linux? || Hardware::CPU.intel?

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "agent-history", "ah"
    else
      system "cargo", "install", *std_cargo_args
    end

    prefix.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-history --version")
    assert_match version.to_s, shell_output("#{bin}/ah --version")
  end
end
