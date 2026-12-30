class BrancherDevBst2131SnapshotControls < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2131-snapshot-controls/brancher-1.2.4-dev.3770-df37e912f059-darwin-arm64"
  version "1.2.4.3770"
  sha256 "b3145ea4aa7fa463edf44f655ce3d8a087a68e7a6b68367223dd4dcdff778757"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3770-df37e912f059-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3770-df37e912f059", shell_output("#{bin}/brancher version")
  end
end
