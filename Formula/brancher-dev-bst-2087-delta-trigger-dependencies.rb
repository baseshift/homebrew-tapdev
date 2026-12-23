class BrancherDevBst2087DeltaTriggerDependencies < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2087-delta-trigger-dependencies/brancher-1.2.4-dev.3682-e84b58dc6adc-darwin-arm64"
  version "1.2.4.3682"
  sha256 "8e7d16c0dcd8b22dc2a921dcd910d9854785aa8fe5940017c84b7e518daf797f"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3682-e84b58dc6adc-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3682-e84b58dc6adc", shell_output("#{bin}/brancher version")
  end
end
