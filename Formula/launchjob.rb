class Launchjob < Formula
  arch = on_arch_conditional arm: "arm64", intel: "amd64"

  desc "Schedule commands and Claude Code prompts with launchd"
  homepage "https://github.com/ken-tunc/launchjob"
  # .github/workflows/launchjob.yml updates the version and both checksums.
  url "https://github.com/ken-tunc/launchjob/releases/download/v0.3.0/launchjob-darwin-#{arch}.tar.gz"
  sha256 on_arch_conditional(
    arm:   "79ce6cae0036dcf15052cbc2d533f5027dc7aec2672f0785bc10a6a94931e2b8",
    intel: "99bd9de5abe9535200f5b81a0077742e83ea489f1923d1c87cee6396fec01c5c",
  )
  license "MIT"

  depends_on :macos

  def install
    bin.install "launchjob"
  end

  def caveats
    <<~EOS
      macOS may ask again for access to folders such as Documents after an
      upgrade. Run a job that needs one with `launchjob run <name>` and answer
      the dialog, or scheduled runs will wait for it until they time out.
    EOS
  end

  test do
    assert_match "launchjob add <name>", shell_output("#{bin}/launchjob help")
    # Reads the job store without registering anything with launchd.
    ENV["LAUNCHJOB_HOME"] = testpath/"home"
    assert_equal "[]", shell_output("#{bin}/launchjob list --json").strip
  end
end
