# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.94"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.94/telltale_darwin_arm64.tar.gz"
      sha256 "4392d1bb5c79ce88abd208b77c20aec8404cb35d97d2da7c54507ab715fff449"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.94/telltale_darwin_amd64.tar.gz"
      sha256 "0db45e3288b1568a8f667aec37ca78d3d40bd91248841d2de6faa611fe4d155c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.94/telltale_linux_arm64.tar.gz"
      sha256 "1ebd1e46e3d726f8e43a458cda54200baa7304ec90babf13b368d02e9c1d02ca"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.94/telltale_linux_amd64.tar.gz"
      sha256 "417271754e1399019ef99c9be065d51ba0aac8895e12636d3f2a303357b2fbdc"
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
