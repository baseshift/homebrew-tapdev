class BrancherDevDeltaSourceScheduling < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/delta-source-scheduling/brancher-1.2.4-dev.3757-fefbe051ddfe-darwin-arm64"
  version "1.2.4.3757"
  sha256 "ee0267bb8b3f58d9cc7881c9fda1a3af5615f3d99a6825c689f67346732e6dfc"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3757-fefbe051ddfe-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3757-fefbe051ddfe", shell_output("#{bin}/brancher version")
  end
end
