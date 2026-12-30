# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.85"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.85/telltale_darwin_arm64.tar.gz"
      sha256 "67b5fe344fd3038e1403e1b17c3637b4f8e10acc2631612b0247fc1017ff4155"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.85/telltale_darwin_amd64.tar.gz"
      sha256 "393fad2d29312907dac083913666ba1aca968d3bde5bf7f2e1edca5e566beb80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.85/telltale_linux_arm64.tar.gz"
      sha256 "b88778f3c6d2b1d82ac2de1d63d9fea38a40a3b5eb7dc1c9ec200412fe8667d4"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.85/telltale_linux_amd64.tar.gz"
      sha256 "096794e7acca4b3c5c5c99aae0e2816b4b637e30365a3e8c40b737f3c0241f37"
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
