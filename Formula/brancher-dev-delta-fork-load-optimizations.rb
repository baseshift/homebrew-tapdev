class BrancherDevDeltaForkLoadOptimizations < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/delta-fork-load-optimizations/brancher-1.2.4-dev.3692-c6d462c046bd-darwin-arm64"
  version "1.2.4.3692"
  sha256 "1c96e23263d0a64b30c975f7fbfe4a19518ee02866c70b30b10fdf13fa90c333"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3692-c6d462c046bd-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3692-c6d462c046bd", shell_output("#{bin}/brancher version")
  end
end
