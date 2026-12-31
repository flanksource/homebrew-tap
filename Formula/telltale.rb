# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.92"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.92/telltale_darwin_arm64.tar.gz"
      sha256 "c118db8ded06f15e55ecc8477700127eb9e2f21fd4e8cc9cf83cbb0cc0137bcd"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.92/telltale_darwin_amd64.tar.gz"
      sha256 "407951d933e08ba8b176b63d2818c19769d4dfff281fed5d6a462f847e7686b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.92/telltale_linux_arm64.tar.gz"
      sha256 "5d1737b5995c186bee6c628b835e4f121e5b39d9c06a12a82f8ff622ff4459fb"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.92/telltale_linux_amd64.tar.gz"
      sha256 "e8f1cd3a5944b51ddaca54fe2134f9660e728a71059e737838de15c884b8f4ac"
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
