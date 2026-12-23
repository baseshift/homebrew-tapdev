class BrancherDevCodexBst2080DeltaTargetReload < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/codex-bst-2080-delta-target-reload/brancher-1.2.4-dev.3667-79cf15cab262-darwin-arm64"
  version "1.2.4.3667"
  sha256 "efe1ca3af6c2cda8d3f935f6f6afdcf8c4325dd2fe9fd6f82afcf5e40e69a9a5"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3667-79cf15cab262-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3667-79cf15cab262", shell_output("#{bin}/brancher version")
  end
end
