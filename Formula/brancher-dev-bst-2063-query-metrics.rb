class BrancherDevBst2063QueryMetrics < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2063-query-metrics/brancher-1.2.4-dev.3636-d77927cd2f4f-darwin-arm64"
  version "1.2.4.3636"
  sha256 "50517e808272517f88c63e10196c46560c6ece04f138d9831a6aa3907d46a552"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3636-d77927cd2f4f-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3636-d77927cd2f4f", shell_output("#{bin}/brancher version")
  end
end
