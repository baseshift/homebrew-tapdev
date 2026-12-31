class BrancherDevBst2139RepserverR3Trust < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2139-repserver-r3-trust/brancher-1.2.5-dev.3800-0b9d3485fc37-darwin-arm64"
  version "1.2.5.3800"
  sha256 "77b32d9633e093935e7010bff8415832c9bcd4ff4a0976a308826bd14f7b4906"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3800-0b9d3485fc37-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3800-0b9d3485fc37", shell_output("#{bin}/brancher version")
  end
end
