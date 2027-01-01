class BrancherDevBst2149PreserveCloneTruncatePrefix < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2149-preserve-clone-truncate-prefix/brancher-1.2.5-dev.3818-70e643a3c1a0-darwin-arm64"
  version "1.2.5.3818"
  sha256 "ab0d1b267895e8ed567da92be13acc46129cf1272f7b45939d953ffa41fb3bd1"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3818-70e643a3c1a0-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3818-70e643a3c1a0", shell_output("#{bin}/brancher version")
  end
end
