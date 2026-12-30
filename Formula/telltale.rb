# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.80"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.80/telltale_darwin_arm64.tar.gz"
      sha256 "8283130c2073fdf8fe0884ef0806a2c04d44e2984467383bb858fba7bad801b1"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.80/telltale_darwin_amd64.tar.gz"
      sha256 "dd0f9cb0f9f15a39608c21dcb174d0f0e5922d370b600dc0018229796294eb1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.80/telltale_linux_arm64.tar.gz"
      sha256 "bcc9260caf5b1d1dda7cda775f14ca84e7aa81d208e8d0a92e8944a9eae4e767"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.80/telltale_linux_amd64.tar.gz"
      sha256 "c7a53b48347ad994c37413e3de5b7d360c65af74a88682d521b9973c45a81648"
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
