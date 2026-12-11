class BrancherDevMongoProxyIdAuthsource < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/mongo-proxy-id-authsource/brancher-1.2.4-dev.3533-dafbf9517ea1-darwin-arm64"
  version "1.2.4.3533"
  sha256 "1183f252cb324cb746b7582c9ae2f034fdcb9a31f504c5bce5e6bc49efdf996a"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3533-dafbf9517ea1-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3533-dafbf9517ea1", shell_output("#{bin}/brancher version")
  end
end
