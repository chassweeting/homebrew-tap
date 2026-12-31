class CopilotSessionViewer < Formula
  desc "Terminal viewer for local GitHub Copilot CLI sessions"
  homepage "https://github.com/chassweeting/copilot-session-viewer"
  url "https://github.com/chassweeting/copilot-session-viewer/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "1014064a74a23fa8a3f5a520b5da6d26abd28c3e399af7020a86bc97a263586c"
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
