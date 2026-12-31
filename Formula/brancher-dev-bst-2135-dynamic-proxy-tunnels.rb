class BrancherDevBst2135DynamicProxyTunnels < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2135-dynamic-proxy-tunnels/brancher-1.2.5-dev.3798-575fd762bda7-darwin-arm64"
  version "1.2.5.3798"
  sha256 "6f5f818f0219d727b16ff50cf4284b1ef106fcade45224bbbafa77318316c93d"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3798-575fd762bda7-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3798-575fd762bda7", shell_output("#{bin}/brancher version")
  end
end
