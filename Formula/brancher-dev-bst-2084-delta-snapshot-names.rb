class BrancherDevBst2084DeltaSnapshotNames < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2084-delta-snapshot-names/brancher-1.2.4-dev.3679-a52e2b3eda86-darwin-arm64"
  version "1.2.4.3679"
  sha256 "8410913bf7e740872229e03812839a96411571fb29ce912e96694b6d440387b6"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3679-a52e2b3eda86-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3679-a52e2b3eda86", shell_output("#{bin}/brancher version")
  end
end
