class Agents < Formula
  desc "One CLI for every coding agent — Claude Code, Codex, Gemini, Cursor, and more"
  homepage "https://agi-cli.sh"
  url "https://registry.npmjs.org/@phnx-labs/agents-cli/-/agents-cli-1.23.92.tgz"
  sha256 "3bd9885a3aae7877210c3bf6d53f13d788df2fd1794ca5101cd3312d08a46609"
  license "FSL-1.1-Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/agents", "#{libexec}/bin/ag"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agents --version")
  end
end
