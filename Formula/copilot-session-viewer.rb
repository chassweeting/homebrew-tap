class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "a95ef5de302204b511ec3c281c9b91cc632a9ebdf71352d7529da90bb3b89062"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage: copilot-sessions", shell_output("#{bin}/copilot-sessions --help")
    assert_match "interactive terminal is required", shell_output("#{bin}/copilot-sessions 2>&1", 1)
  end
end
