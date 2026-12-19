class Agyq < Formula
  desc "Local multi-account quota viewer for Antigravity CLI"
  homepage "https://github.com/iTofu/agyq"
  url "https://github.com/iTofu/agyq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4bbc07fdc50b23c77d19a45cc0cace829d435f73da357f62a3106c18bb1d3c90"
  license "MIT"

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      Run agyq setup to connect Antigravity CLI's status line.
      Sign in to agy and run agyq add for each account you want to track.
      Open a new agy session to start capturing quota.

      Before uninstalling, run agyq setup --remove to restore your status line.
    EOS
  end

  test do
    assert_equal "agyq #{version}", shell_output("#{bin}/agyq --version").strip
    system bin/"agyq", "setup"
    system bin/"agyq", "add", "demo@example.com"
    event = '{"email":"demo@example.com","quota":{"gemini-5h":{"remaining_fraction":0.25}}}'
    pipe_output("#{bin}/agyq capture", event, 0)
    assert_match "75%", shell_output("#{bin}/agyq --offline")
    system bin/"agyq", "setup", "--remove"
    refute_path_exists testpath/".gemini/antigravity-cli/settings.json"
  end
end
