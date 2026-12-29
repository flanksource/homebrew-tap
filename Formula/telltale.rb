# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.69"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.69/telltale_darwin_arm64.tar.gz"
      sha256 "e8cfa975a17e82d34cf6bc83b096c176c401763e05b89d8a8548ead50bffafc9"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.69/telltale_darwin_amd64.tar.gz"
      sha256 "dc8f881fe9675c972d29cd9da7d665a6be057a433c91d72918387569d15d8304"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.69/telltale_linux_arm64.tar.gz"
      sha256 "7765fba456cf90198f01600d6fcecd147ca677c9e9136308ae59081624633bbd"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.69/telltale_linux_amd64.tar.gz"
      sha256 "7ea810e5953abc40e0fb82ce9cce7dca5d4c601acf4b3a8ac29dd313f9d71d91"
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
