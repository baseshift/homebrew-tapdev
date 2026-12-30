class BrancherDevBst2115RetainedPartialUniqueOwners < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2115-retained-partial-unique-owners/brancher-1.2.4-dev.3746-de2171a34791-darwin-arm64"
  version "1.2.4.3746"
  sha256 "db05b30331b41a66e3aa4d98abe3892e86755977f90584fce5d0738da200eb38"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3746-de2171a34791-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3746-de2171a34791", shell_output("#{bin}/brancher version")
  end
end
