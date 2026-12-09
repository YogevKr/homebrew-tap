class AgentHistory < Formula
  desc "Search Claude Code, Codex CLI, Pi, and Antigravity CLI sessions"
  homepage "https://github.com/YogevKr/agent-history"
  version "0.1.13"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/YogevKr/agent-history/releases/download/v0.1.13/agent-history-v0.1.13-darwin-arm64.tar.gz"
    sha256 "920ddf073e9448490897d68ac6ac4c9b84c3245dd958362e1dfa94f40f56ef62"
  else
    url "https://github.com/YogevKr/agent-history/archive/refs/tags/v0.1.13.tar.gz"
    sha256 "c0fbf90af47c6f4577f366dc8a79c673e0c46ce15234f679dbbffa69c9dcaf6b"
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
