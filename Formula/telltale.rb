# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.95"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.95/telltale_darwin_arm64.tar.gz"
      sha256 "52002aeb22b2c99ac1aabefd0c59dc251eb28fb4623d263586827ed39b6997b6"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.95/telltale_darwin_amd64.tar.gz"
      sha256 "59cdde4fe45e5f8024fc3590274605b9f745b97097b458701ebf47aaddae6b53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.95/telltale_linux_arm64.tar.gz"
      sha256 "06f54964dab34232e81fee9e946baacb4c3b8243962fc8671ecfac5f1e363f85"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.95/telltale_linux_amd64.tar.gz"
      sha256 "fb2f4c0755c81abe8520a6208982032359ae8fcfbcd77be98ca7faf491f9d62a"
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
