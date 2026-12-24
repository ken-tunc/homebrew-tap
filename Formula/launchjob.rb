class Launchjob < Formula
  desc "Schedule commands and Claude Code prompts with launchd"
  homepage "https://github.com/ken-tunc/launchjob"
  license "MIT"
  head "https://github.com/ken-tunc/launchjob.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  deny_network_access!

  def install
    system "go", "build", *std_go_args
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
