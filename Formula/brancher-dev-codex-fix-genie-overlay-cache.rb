class BrancherDevCodexFixGenieOverlayCache < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/codex-fix-genie-overlay-cache/brancher-1.2.4-dev.3660-3a1093b79fcf-darwin-arm64"
  version "1.2.4.3660"
  sha256 "15a0ef02781d588cea732fd75926746d19207dcb30174072906b70b7b6c1127b"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3660-3a1093b79fcf-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3660-3a1093b79fcf", shell_output("#{bin}/brancher version")
  end
end
