class BrancherDevBst2128BaseguardP1 < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2128-baseguard-p1/brancher-1.2.5-dev.3793-4d40c56bcae2-darwin-arm64"
  version "1.2.5.3793"
  sha256 "de1f8659815f9e7a9068c1cb840fa3cfef919a186ba31e5dd99ab74ad4410aab"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3793-4d40c56bcae2-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3793-4d40c56bcae2", shell_output("#{bin}/brancher version")
  end
end
