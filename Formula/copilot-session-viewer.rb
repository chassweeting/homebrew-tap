class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "5e143f9a5b29036f3699fc8466757a9fd904f7af25ae130f3c9b0f0c665c6c2d"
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
