class BrancherDevBst2149PreserveCloneTruncatePrefix < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2149-preserve-clone-truncate-prefix/brancher-1.2.5-dev.3816-fbf2a008d690-darwin-arm64"
  version "1.2.5.3816"
  sha256 "add212f9246cf75fc5aa1d2862e6e4c1161ef3968b0e3328a5c6af7d21d723f4"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3816-fbf2a008d690-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3816-fbf2a008d690", shell_output("#{bin}/brancher version")
  end
end
