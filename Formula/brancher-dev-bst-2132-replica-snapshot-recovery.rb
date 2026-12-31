class BrancherDevBst2132ReplicaSnapshotRecovery < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2132-replica-snapshot-recovery/brancher-1.2.4-dev.3776-70d7184c5437-darwin-arm64"
  version "1.2.4.3776"
  sha256 "55b18c3f26fe26aeb2ed6580de23c231231c056982b83748de28fec7c7e04b01"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3776-70d7184c5437-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3776-70d7184c5437", shell_output("#{bin}/brancher version")
  end
end
