# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.97"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.97/telltale_darwin_arm64.tar.gz"
      sha256 "b76013d535a88b71a37940db71d6618c764cbaf35bea42035439aae31e3f8732"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.97/telltale_darwin_amd64.tar.gz"
      sha256 "7ad5d81df9280288f76fb9f6370a189e4d0d7208131ddee4945db31a0d5aa439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.97/telltale_linux_arm64.tar.gz"
      sha256 "5bbc102b12067f0dfc635d81eb6f9c38e90d6d145b14411350b7d7c846727d7b"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.97/telltale_linux_amd64.tar.gz"
      sha256 "b690bc67a896cc783ca6190089aafb780373177d64b4fca0c6c7f0acf7f0b5bd"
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
