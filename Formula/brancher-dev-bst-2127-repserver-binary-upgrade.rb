class BrancherDevBst2127RepserverBinaryUpgrade < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2127-repserver-binary-upgrade/brancher-1.2.5-dev.3787-8167cd9e9cf6-darwin-arm64"
  version "1.2.5.3787"
  sha256 "544dae7902a5e7ddc1d8fc49b0c1517b69780cb56b862e6e46c79290fd8dafe8"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3787-8167cd9e9cf6-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3787-8167cd9e9cf6", shell_output("#{bin}/brancher version")
  end
end
