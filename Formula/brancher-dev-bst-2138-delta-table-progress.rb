class BrancherDevBst2138DeltaTableProgress < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2138-delta-table-progress/brancher-1.2.5-dev.3796-410dc3004288-darwin-arm64"
  version "1.2.5.3796"
  sha256 "227df92e4a1f2562f68f165e109e52d5379aeb303307779d6c5e01a5c343b6c7"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3796-410dc3004288-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3796-410dc3004288", shell_output("#{bin}/brancher version")
  end
end
