class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d74d4d0a83fd530555e328a6551fcbb525e702759a2ff6a1af7b77eab581234b"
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
