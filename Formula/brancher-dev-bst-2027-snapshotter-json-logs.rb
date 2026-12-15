class BrancherDevBst2027SnapshotterJsonLogs < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2027-snapshotter-json-logs/brancher-1.2.4-dev.3591-f2d6346c26d7-darwin-arm64"
  version "1.2.4.3591"
  sha256 "df6686ede4806f78db83c87637b30dc41ac17d2044a9b1f61b9642cc8504f2c8"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3591-f2d6346c26d7-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3591-f2d6346c26d7", shell_output("#{bin}/brancher version")
  end
end
