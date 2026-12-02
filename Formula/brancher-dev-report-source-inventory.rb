class BrancherDevReportSourceInventory < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/report-source-inventory/brancher-1.2.4-dev.3464-1c04dc29792f-darwin-arm64"
  version "1.2.4.3464"
  sha256 "002f3d1063c165f785fab163e348aa1048a9c0ca939dc361919cb24064093203"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3464-1c04dc29792f-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3464-1c04dc29792f", shell_output("#{bin}/brancher version")
  end
end
