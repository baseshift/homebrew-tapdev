class BrancherDevBst2143PostgresDeltaImprovements < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2143-postgres-delta-improvements/brancher-1.2.5-dev.3808-c1df2f49e2d4-darwin-arm64"
  version "1.2.5.3808"
  sha256 "75df7ce1feef6681dee91d5ded4e0e8b641f2ca99d34af3d7b16197853084b29"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3808-c1df2f49e2d4-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3808-c1df2f49e2d4", shell_output("#{bin}/brancher version")
  end
end
