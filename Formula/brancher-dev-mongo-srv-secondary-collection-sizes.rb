class BrancherDevMongoSrvSecondaryCollectionSizes < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/mongo-srv-secondary-collection-sizes/brancher-1.2.4-dev.3445-d05771325007-darwin-arm64"
  version "1.2.4.3445"
  sha256 "844eaa29c39bfb3e70ac680da71b7b3a1a8c903c0e283df83f01b0477332c079"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3445-d05771325007-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3445-d05771325007", shell_output("#{bin}/brancher version")
  end
end
