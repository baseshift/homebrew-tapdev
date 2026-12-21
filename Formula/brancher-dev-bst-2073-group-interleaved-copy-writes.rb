class BrancherDevBst2073GroupInterleavedCopyWrites < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2073-group-interleaved-copy-writes/brancher-1.2.4-dev.3643-aabe54ea2681-darwin-arm64"
  version "1.2.4.3643"
  sha256 "667e7c74dba63dc81a76b2db367a263354b67ad278504c49d0c5897d00e8b936"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3643-aabe54ea2681-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3643-aabe54ea2681", shell_output("#{bin}/brancher version")
  end
end
