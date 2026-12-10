class BrancherDevBaseguardOptimizations < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/baseguard-optimizations/brancher-1.2.4-dev.3529-304ab2719a51-darwin-arm64"
  version "1.2.4.3529"
  sha256 "057d48c65006b86ad71f8b319369521ee0bd8482b444d4b6044cb8c5bdb01d03"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3529-304ab2719a51-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3529-304ab2719a51", shell_output("#{bin}/brancher version")
  end
end
