class Launchjob < Formula
  arch = on_arch_conditional arm: "arm64", intel: "amd64"

  desc "Schedule commands and Claude Code prompts with launchd"
  homepage "https://github.com/ken-tunc/launchjob"
  # .github/workflows/launchjob.yml updates the version and both checksums.
  url "https://github.com/ken-tunc/launchjob/releases/download/v0.1.0/launchjob-darwin-#{arch}.tar.gz"
  sha256 on_arch_conditional(
    arm:   "6bc3d25917968e74a9ce9a6f734f2dee80e730aabdf2a06ae467f718a074a05e",
    intel: "aafd61ac9028ba3358147d0648aa5f6e34a6ee9e5e051901af11a84c8636ea80",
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
