class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/26386b0e5f9a2161e210186805b6dbc458a4daad.tar.gz"
  version "0.1.0"
  sha256 "4bb55a6c509bcaebb3d3ca0cb7e0fe95a52b7a2e4edad214d2ea38bf90afe06d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage: session-tui", shell_output("#{bin}/session-tui --help")
    assert_match "interactive terminal is required", shell_output("#{bin}/session-tui 2>&1", 1)
  end
end
