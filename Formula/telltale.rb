# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.89"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.89/telltale_darwin_arm64.tar.gz"
      sha256 "a38b81e1787c1a3da34212d1b5c068d9c41e7cce798902c782ccc63ed012ab06"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.89/telltale_darwin_amd64.tar.gz"
      sha256 "f6b105550aef4cb370e2425cdc6285578c1a31fff251d0efbff592e606ba19dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.89/telltale_linux_arm64.tar.gz"
      sha256 "d365ec19618521b1247c19d1ff355e88b369548e823276b714f7e2d455119fb5"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.89/telltale_linux_amd64.tar.gz"
      sha256 "7e180469fcdfa7937596712f0d6600e199e84d6d0c848e49fbf1b9c12767240b"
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
