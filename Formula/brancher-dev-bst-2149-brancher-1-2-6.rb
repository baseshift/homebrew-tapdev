class BrancherDevBst2149Brancher126 < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2149-brancher-1-2-6/brancher-1.2.6-dev.3821-019f34bb352f-darwin-arm64"
  version "1.2.6.3821"
  sha256 "ce0bddd867fdc63822ea1d5a0b69b92d01d38fc13c6e21cc5ca0ae3b30cd7f03"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.6-dev.3821-019f34bb352f-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.6-dev.3821-019f34bb352f", shell_output("#{bin}/brancher version")
  end
end
