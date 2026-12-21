class BrancherDevBst2072ReuseChunkCipherAndSkipLruPromotion < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2072-reuse-chunk-cipher-and-skip-lru-promotion/brancher-1.2.4-dev.3641-bb889a396e79-darwin-arm64"
  version "1.2.4.3641"
  sha256 "64716d3f20261dde75d54440aedaabee0e9e25e55691f44e297fdd52fc0fb4da"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3641-bb889a396e79-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3641-bb889a396e79", shell_output("#{bin}/brancher version")
  end
end
