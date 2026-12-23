class BrancherDevBst2088DeltaAdditiveColumns < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2088-delta-additive-columns/brancher-1.2.4-dev.3685-49a244343b2d-darwin-arm64"
  version "1.2.4.3685"
  sha256 "ad239cacb3bc89f88f5763b25e943b4cdbc7eec8eae7d05210d79b6f602ef111"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3685-49a244343b2d-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3685-49a244343b2d", shell_output("#{bin}/brancher version")
  end
end
