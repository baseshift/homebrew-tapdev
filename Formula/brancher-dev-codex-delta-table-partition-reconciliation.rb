class BrancherDevCodexDeltaTablePartitionReconciliation < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/codex-delta-table-partition-reconciliation/brancher-1.2.4-dev.3673-dedb486b890f-darwin-arm64"
  version "1.2.4.3673"
  sha256 "9bed96ff32dc330b8d741bd7316f95b56efb44d3b8c887affe2376a534944b33"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3673-dedb486b890f-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3673-dedb486b890f", shell_output("#{bin}/brancher version")
  end
end
