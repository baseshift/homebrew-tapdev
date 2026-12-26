class BrancherDevBst2102DeltaMemoryLogging < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2102-delta-memory-logging/brancher-1.2.4-dev.3715-763b1bacf91a-darwin-arm64"
  version "1.2.4.3715"
  sha256 "787397cd25e20c2e004740dc8aff9cfab951b66dc5b30da1e79892e5edd3b935"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3715-763b1bacf91a-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3715-763b1bacf91a", shell_output("#{bin}/brancher version")
  end
end
