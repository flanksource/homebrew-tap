# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.75"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.75/telltale_darwin_arm64.tar.gz"
      sha256 "1d9f9484ab546588b71c6c88093de0a6b39b3b085db3fa648197087e0f007ae1"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.75/telltale_darwin_amd64.tar.gz"
      sha256 "19991161ceadcc2a30161f5f0c180e3494e4190721c8386a5b7e8157fce325e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.75/telltale_linux_arm64.tar.gz"
      sha256 "4ff684d3882cdc81655760702863f1155435e02e2a0a5a9d894af017db46427c"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.75/telltale_linux_amd64.tar.gz"
      sha256 "efd3e134cbfa02145262f5ea5aed08165b3a78807d09dba01e456fecc0fb0e7a"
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
