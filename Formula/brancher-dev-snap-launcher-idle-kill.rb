class BrancherDevSnapLauncherIdleKill < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/snap-launcher-idle-kill/brancher-1.2.4-dev.3599-0678c98a7c71-darwin-arm64"
  version "1.2.4.3599"
  sha256 "eeeaadef5adb1bdf817eb2b927ea43cc005c5a9ca2d1d2db013c843086554e67"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3599-0678c98a7c71-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3599-0678c98a7c71", shell_output("#{bin}/brancher version")
  end
end
