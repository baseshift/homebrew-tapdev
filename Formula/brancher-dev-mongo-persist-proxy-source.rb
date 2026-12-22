class BrancherDevMongoPersistProxySource < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/mongo-persist-proxy-source/brancher-1.2.4-dev.3664-e2b0819f5ffb-darwin-arm64"
  version "1.2.4.3664"
  sha256 "20a9e450681706e1000d8bcc1aed2c0b1cb0d64e5f102090c29ffc67d597475d"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3664-e2b0819f5ffb-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3664-e2b0819f5ffb", shell_output("#{bin}/brancher version")
  end
end
