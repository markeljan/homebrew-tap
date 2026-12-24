class DomainsFun < Formula
  desc "Research domain prices, review offers and track renewals from your terminal"
  homepage "https://domains.fun/developers#cli"
  url "https://domains.fun/downloads/domains-fun-cli-1.2.0.tgz"
  sha256 "674530ee1272a1d3578456df93aedc3a0d2c32c6466ed918e6b97948c76f1190"
  license :cannot_represent

  depends_on "node"

  def install
    bin.install "bin/domains-fun.cjs" => "domains-fun"
  end

  test do
    help = shell_output("#{bin}/domains-fun --help")
    assert_match "domains.fun for Node.js", help
    assert_match "domains-fun vercel --csv", help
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
