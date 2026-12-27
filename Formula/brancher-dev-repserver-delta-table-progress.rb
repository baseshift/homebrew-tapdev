class BrancherDevRepserverDeltaTableProgress < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/repserver-delta-table-progress/brancher-1.2.4-dev.3718-434549906075-darwin-arm64"
  version "1.2.4.3718"
  sha256 "bc005d81e330e5c290b092bacdb026b37cb5da682f422380d6c46ef578f951cb"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3718-434549906075-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3718-434549906075", shell_output("#{bin}/brancher version")
  end
end
