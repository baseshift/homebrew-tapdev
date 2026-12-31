class BrancherDevBst2074Brancher125 < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2074-brancher-1-2-5/brancher-1.2.5-dev.3782-95de562f401b-darwin-arm64"
  version "1.2.5.3782"
  sha256 "9774a7b6cd9e412a9971029babd90b076797770a4c0c8be9f034e538415d896c"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.5-dev.3782-95de562f401b-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.5-dev.3782-95de562f401b", shell_output("#{bin}/brancher version")
  end
end
