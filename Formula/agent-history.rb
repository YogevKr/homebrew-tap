class AgentHistory < Formula
  desc "Search Claude Code, Codex CLI, Pi, and Antigravity CLI sessions"
  homepage "https://github.com/YogevKr/agent-history"
  version "0.1.14"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/YogevKr/agent-history/releases/download/v0.1.14/agent-history-v0.1.14-darwin-arm64.tar.gz"
    sha256 "b4714fd81fd86efb7e703939fc9ab33f1d6d6c16ec7106dc302baea6e5dd36e6"
  else
    url "https://github.com/YogevKr/agent-history/archive/refs/tags/v0.1.14.tar.gz"
    sha256 "a335fce5573193c0f96bb277877615fa44c02bec389b55b3e595a1b201735830"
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
