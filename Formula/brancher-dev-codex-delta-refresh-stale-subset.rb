class BrancherDevCodexDeltaRefreshStaleSubset < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/codex-delta-refresh-stale-subset/brancher-1.2.4-dev.3676-c1cf3761c7a3-darwin-arm64"
  version "1.2.4.3676"
  sha256 "14fa33977dce3af4773587cabfc68ed646d7fd79092a45e7ffbcb0707ae0c624"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3676-c1cf3761c7a3-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3676-c1cf3761c7a3", shell_output("#{bin}/brancher version")
  end
end
