class BrancherDevBst2149PreserveCloneTruncatePrefix < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2149-preserve-clone-truncate-prefix/brancher-1.2.5-dev.3815-fbf2a008d690-darwin-arm64"
  version "1.2.5.3815"
  sha256 "ded079e6287f518b9541d9d0ce0aee26c910ecd56f0e7a17f6da3dd38cb4d33a"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3815-fbf2a008d690-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3815-fbf2a008d690", shell_output("#{bin}/brancher version")
  end
end
