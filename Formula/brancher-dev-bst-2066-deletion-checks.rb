class BrancherDevBst2066DeletionChecks < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2066-deletion-checks/brancher-1.2.4-dev.3633-f7ac6db10457-darwin-arm64"
  version "1.2.4.3633"
  sha256 "94a4b23763d191caea4572e8666bf024ab22b0f4d68d0f6273693b132fa3aa92"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3633-f7ac6db10457-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3633-f7ac6db10457", shell_output("#{bin}/brancher version")
  end
end
