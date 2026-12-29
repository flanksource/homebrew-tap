# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.71"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.71/telltale_darwin_arm64.tar.gz"
      sha256 "3bb25565014d0fbe970b20fb09dccf1b30cb41984bb84abc4574d4653743b0fe"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.71/telltale_darwin_amd64.tar.gz"
      sha256 "33a60fb7e1d515830ab0915d2fa76c80a663a3683e5efab13a065f2a38eb2b0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.71/telltale_linux_arm64.tar.gz"
      sha256 "98c152f7573301da91bb52129dae026824dbedadc1063dd268eef4c8f12e2776"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.71/telltale_linux_amd64.tar.gz"
      sha256 "ffc62623f0ce4614985f8b617759e2050723da4592f709b54e91d0b8aa5f0786"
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
