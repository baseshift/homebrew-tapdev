class BrancherDevPgSnapshotRolesRls < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/pg-snapshot-roles-rls/brancher-1.2.4-dev.3468-10d780484093-darwin-arm64"
  version "1.2.4.3468"
  sha256 "48c681ee99ef874fb2f8fc9c46ba248e6dff05d3cf158ce5f7576c3b8fc5c740"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3468-10d780484093-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3468-10d780484093", shell_output("#{bin}/brancher version")
  end
end
