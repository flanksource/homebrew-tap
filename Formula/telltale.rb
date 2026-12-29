# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.78"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.78/telltale_darwin_arm64.tar.gz"
      sha256 "1f0891f4a42a4e6e27df7006f094bf697fb33b861b524f82a51582a04dfe8ac5"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.78/telltale_darwin_amd64.tar.gz"
      sha256 "2fb053332b142c2b4060b4b76ed11451e9b9a636fb7e6606b6a3cb41d951fa04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.78/telltale_linux_arm64.tar.gz"
      sha256 "e8b3611a33105a4920a0c0ce59a86a6387d4d65863c0d608f70b8a637b6374ae"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.78/telltale_linux_amd64.tar.gz"
      sha256 "1603c5d0c28c7e03fd5d27822af541f5ab5b295531490ecdddcdaa0257956b55"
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
