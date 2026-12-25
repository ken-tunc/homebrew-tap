class Launchjob < Formula
  arch = on_arch_conditional arm: "arm64", intel: "amd64"

  desc "Schedule commands and Claude Code prompts with launchd"
  homepage "https://github.com/ken-tunc/launchjob"
  # .github/workflows/launchjob.yml updates the version and both checksums.
  url "https://github.com/ken-tunc/launchjob/releases/download/v0.2.0/launchjob-darwin-#{arch}.tar.gz"
  sha256 on_arch_conditional(
    arm:   "dfc274476cce616d6f9e7571599b47be8317d2e133f635fb0f150c8a0e3cf82f",
    intel: "27f44d3bd7d58f8205efba399904ff09443e6cac19ea2e0784fcf1feeaf80de9",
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
