# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.91"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.91/telltale_darwin_arm64.tar.gz"
      sha256 "215ccdd52c327f4bc15c2943673f344edea25896bad16f41972ecd828b24cf56"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.91/telltale_darwin_amd64.tar.gz"
      sha256 "c181b6238d8ee857b0425a27ac04a2247dcdb0ae7b58d2c9ceb157332e8db0ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.91/telltale_linux_arm64.tar.gz"
      sha256 "e8cf12296e763be384ac7b01ddfff76303197fe57edca5fa17145de055f553cb"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.91/telltale_linux_amd64.tar.gz"
      sha256 "95f985d6e08f75f4f97e6cf92752922c89376de6969230ffe98fa6bb54444b00"
    end
  end

  def install
    bin.install "telltale"
    # Keys in a Mac's Secure Enclave need it.
    bin.install "telltale-enclave" if File.exist?("telltale-enclave")
    generate_completions_from_executable(bin/"telltale", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/telltale --version")
  end
end
