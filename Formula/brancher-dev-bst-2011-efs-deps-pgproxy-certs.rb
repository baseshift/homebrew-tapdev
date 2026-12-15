class BrancherDevBst2011EfsDepsPgproxyCerts < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2011-efs-deps-pgproxy-certs/brancher-1.2.4-dev.3576-c152fe3e9a33-darwin-arm64"
  version "1.2.4.3576"
  sha256 "a862354e35ee55bec09caacf2d2edd1b7e10937682af5d2f4feb482ab0a2abda"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3576-c152fe3e9a33-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3576-c152fe3e9a33", shell_output("#{bin}/brancher version")
  end
end
