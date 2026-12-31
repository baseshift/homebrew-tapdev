class BrancherDevBst2127BaseguardProduction < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2127-baseguard-production/brancher-1.2.4-dev.3773-b17cdb3c16f2-darwin-arm64"
  version "1.2.4.3773"
  sha256 "028ca77ad80d1f58ebe5fe14f055dc0e21482c9e389890a29a445023fda4335c"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3773-b17cdb3c16f2-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3773-b17cdb3c16f2", shell_output("#{bin}/brancher version")
  end
end
