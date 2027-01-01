class BrancherDevBst2149Brancher126 < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2149-brancher-1-2-6/brancher-1.2.6-dev.3820-019f34bb352f-darwin-arm64"
  version "1.2.6.3820"
  sha256 "31aee08f390f80d506a8e2cc90f33b5618df8102c780e592087b4826ffc311b8"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.6-dev.3820-019f34bb352f-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.6-dev.3820-019f34bb352f", shell_output("#{bin}/brancher version")
  end
end
