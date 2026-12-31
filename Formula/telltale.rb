# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.88"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.88/telltale_darwin_arm64.tar.gz"
      sha256 "2a60ecfd6a865e3c8178c673ffba9c4424c6f28a25c564ab115fa1ec70b1b235"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.88/telltale_darwin_amd64.tar.gz"
      sha256 "cdef6b3afca1d4e8e913076e7638aa40f42ffd8c9e3d6bb749f7c365b98df9c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.88/telltale_linux_arm64.tar.gz"
      sha256 "2a134597d0debf5e024b5163085cd61839b2a6b30a6854a002baf3a731aafae1"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.88/telltale_linux_amd64.tar.gz"
      sha256 "1384207d3b3c9a192c3d6f768ed185a445f43f92dac82e00ed7c6511e601e48d"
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
