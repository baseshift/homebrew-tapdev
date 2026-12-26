class BrancherDevBst2101DeltaSecondaryUnique < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2101-delta-secondary-unique/brancher-1.2.4-dev.3709-9565bba7ec81-darwin-arm64"
  version "1.2.4.3709"
  sha256 "67ec0343a484cde0ebd6e0ee7ce7e21b8f3251ecf90d66255336a45a283d05c7"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3709-9565bba7ec81-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3709-9565bba7ec81", shell_output("#{bin}/brancher version")
  end
end
