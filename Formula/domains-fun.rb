class DomainsFun < Formula
  desc "Research domain prices, review offers and track renewals from your terminal"
  homepage "https://domains.fun/developers#cli"
  url "https://domains.fun/downloads/domains-fun-cli-1.1.0.tgz"
  sha256 "a7007fc5419bdcef076aed7c233b189db7a5c2e45c36d9d0825df7b123f5274a"
  license :cannot_represent

  depends_on "node"

  def install
    bin.install "bin/domains-fun.cjs" => "domains-fun"
  end

  test do
    assert_match "domains.fun for Node.js", shell_output("#{bin}/domains-fun --help")
    (testpath/"names.csv").write <<~CSV
      Domain,Expiry,AutoRenew
      example.com,2032-12-01,Off
      example.org,2032-12-05,On
    CSV
    assert_equal version.to_s, shell_output("#{bin}/domains-fun --version").strip
    report = JSON.parse(shell_output("#{bin}/domains-fun audit < names.csv"))
    assert_equal 2, report.fetch("unique")
    refute_match "example.com", report.to_s
    assert_match "Enter only a domain name", shell_output("#{bin}/domains-fun value invalid_name 2>&1", 1)
  end
end
