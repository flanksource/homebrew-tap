# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.99"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.99/telltale_darwin_arm64.tar.gz"
      sha256 "363547ce1ca7a5d2dbf98345cde6e40464e54f84b7ee1dcba7f6b1c1e0679a27"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.99/telltale_darwin_amd64.tar.gz"
      sha256 "fb522bf9540407d86eaacbcb9f5b8fb6eb071b51a4122334f0dd959136cea4ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.99/telltale_linux_arm64.tar.gz"
      sha256 "781710bd27691ba157eb9ecb45bda6fe7f3d77d5e5371e33366652c6d62e1d3e"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.99/telltale_linux_amd64.tar.gz"
      sha256 "28df339606ea279530db4f827c1a1197b9b876a6560c72f81457ab300b1c3bcf"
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
