class BrancherDevBst2089DeltaVacuumScope < Formula
  desc "Local database branching for PostgreSQL, MySQL, and MongoDB"
  homepage "https://baseshift.com"
  url "https://dl.baseshift.com/brancher/dev/bst-2089-delta-vacuum-scope/brancher-1.2.4-dev.3688-bf0abb132750-darwin-arm64"
  version "1.2.4.3688"
  sha256 "9c32dc3a1cefd22c80930c2eb3616e2235737b59121e1f601c816b5ae48ecfb6"

  depends_on "libgcrypt"
  depends_on "zstd"

  conflicts_with "brancher", because: "both install the brancher command"

  def install
    bin.install "brancher-1.2.4-dev.3688-bf0abb132750-darwin-arm64" => "brancher"
  end

  test do
    assert_match "1.2.4-dev.3688-bf0abb132750", shell_output("#{bin}/brancher version")
  end
end
