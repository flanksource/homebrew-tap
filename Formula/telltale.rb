# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.96"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.96/telltale_darwin_arm64.tar.gz"
      sha256 "2a79192584ea9a87f54b7aecd96c426598b5ffd9d40569d385b95e7a6c040e74"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.96/telltale_darwin_amd64.tar.gz"
      sha256 "0301ba1ac3ee662b53c4178c0a37b0dfce5368255b51857c87b87ef960c35e4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.96/telltale_linux_arm64.tar.gz"
      sha256 "b5d785b042461507d506c880745a0fe38f4e186dc21345f02c6f96a6658465ff"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.96/telltale_linux_amd64.tar.gz"
      sha256 "454ab98f2dd4009b36e474e5b38986d521cdd3a542936d046398b5d3c3e68d83"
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
