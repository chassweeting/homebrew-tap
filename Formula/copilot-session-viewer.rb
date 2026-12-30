class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "c2d4b631d61fc9d435b94366ad5c9fdac9a210f9d04de64f2a119cf7b752e8a7"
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
