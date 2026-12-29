class BrancherDevBst2108DeltaIdentityOwners < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2108-delta-identity-owners/brancher-1.2.4-dev.3734-88d54a41c702-darwin-arm64"
  version "1.2.4.3734"
  sha256 "d411f550c8ba44a1f4deecd56293cbdda26c9858b99b7fe785b0f218b2027cd3"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3734-88d54a41c702-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3734-88d54a41c702", shell_output("#{bin}/brancher version")
  end
end
