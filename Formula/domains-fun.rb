class DomainsFun < Formula
  desc "Research domain prices, review offers and track renewals from your terminal"
  homepage "https://domains.fun/developers#cli"
  url "https://domains.fun/downloads/domains-fun-cli-1.0.0.tgz"
  sha256 "5fe7d2bd776a5174254aa3bc9e6d905c4b841c3f1b24496fd12015aa7e2fefb1"
  license :cannot_represent

  depends_on "node"

  def install
    bin.install "bin/domains-fun.cjs" => "domains-fun"
  end

  test do
    assert_match "domains.fun for Node.js", shell_output("#{bin}/domains-fun --help")
    assert_match "Enter only a domain name", shell_output("#{bin}/domains-fun value invalid_name 2>&1", 1)
  end
end
