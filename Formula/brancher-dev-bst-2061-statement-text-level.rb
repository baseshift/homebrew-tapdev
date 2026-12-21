class BrancherDevBst2061StatementTextLevel < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2061-statement-text-level/brancher-1.2.4-dev.3647-9ce6254e85b1-darwin-arm64"
  version "1.2.4.3647"
  sha256 "e52d5160bf3230874d3d446ed900c1c31be378711143fa6afd49d6eb6f6737a5"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3647-9ce6254e85b1-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3647-9ce6254e85b1", shell_output("#{bin}/brancher version")
  end
end
