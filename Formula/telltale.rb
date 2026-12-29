# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.79"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.79/telltale_darwin_arm64.tar.gz"
      sha256 "dcbbcf2a7f1cc314b6be55e1aebfd44ab668a9912710f7085b0295bbcbfb21a3"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.79/telltale_darwin_amd64.tar.gz"
      sha256 "1ce1ce878397a67dad263d6b90c9b564cdc673ba674c1410212d822438f1a48b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.79/telltale_linux_arm64.tar.gz"
      sha256 "9dec70820c1f834d28d805822813d2a712c4acc7b1d85cdf560fcbfd4b8c21e3"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.79/telltale_linux_amd64.tar.gz"
      sha256 "13c7da5fc504ef6b4dad76ec6dec91a40659a81112f41dfc09c7a2b7dbbeafd3"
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
