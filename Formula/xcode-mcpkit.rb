class XcodeMcpkit < Formula
  desc "Use Xcode build, test, preview, and editing tools through MCP"
  homepage "https://github.com/lynns-lab/XcodeMCPKit"
  url "https://github.com/lynns-lab/XcodeMCPKit/releases/download/v0.30.0/xcode-mcpkit-darwin-arm64.tar.gz"
  sha256 "44d45ff75ac4045fa5fa5a07b6ef11ec8190538ad7ab6ed8577637f13403907c"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install Dir["libexec/*"]
    bin.install_symlink libexec/"xcode-mcp-server"
  end

  def caveats
    <<~EOS
      Start the server before connecting MCP clients:
        xcode-mcp-server

      Xcode is required at runtime. Headless tools require Xcode's native service contracts.
      Restart the server after upgrading. If an older standalone installation is on PATH,
      use the Homebrew executable at #{opt_bin}/xcode-mcp-server.
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/xcode-mcp-server --version").strip
    assert_equal "xcode-mcp-server --listen 127.0.0.1:0",
                 shell_output("#{bin}/xcode-mcp-server --host 127.0.0.1 --port 0 --dry-run").strip
    system "codesign", "--verify", "--deep", "--strict", libexec/"XcodeMCPNativeHost.app"
  end
end
