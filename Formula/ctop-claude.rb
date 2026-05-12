class CtopClaude < Formula
  desc "Terminal UI for monitoring and managing Claude Code sessions"
  homepage "https://github.com/aakashadesara/ctop"
  url "https://registry.npmjs.org/ctop-claude/-/ctop-claude-2.0.1.tgz"
  sha256 "5b235fcb94e8714b222b4091fcb2d6536f01b04a41504deda0e1b8af2c18a28e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "ctop", shell_output("#{bin}/ctop --help")
  end
end
