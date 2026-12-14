class BrancherDevBst1999ConnectorKmsSources < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-1999-connector-kms-sources/brancher-1.2.4-dev.3562-c36b63fc7ea3-darwin-arm64"
  version "1.2.4.3562"
  sha256 "e5ff25a5745c51b6d0f774922c30aa272457d5f9167cb9553f5090fd1c21843f"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3562-c36b63fc7ea3-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3562-c36b63fc7ea3", shell_output("#{bin}/brancher version")
  end
end
