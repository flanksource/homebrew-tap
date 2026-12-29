# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.74"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.74/telltale_darwin_arm64.tar.gz"
      sha256 "7671a0fbb6dfd549835932928614f69904bb092fb5289ba6e15270e2ccdedf69"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.74/telltale_darwin_amd64.tar.gz"
      sha256 "7122dd1383bf6190b048fb83a4a3bdeb72acc235b2087771507414e58d7643a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.74/telltale_linux_arm64.tar.gz"
      sha256 "50164e039222c0e51345b9fa731e5757f3155ea55c66fd4b8806296224a13e39"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.74/telltale_linux_amd64.tar.gz"
      sha256 "68e3266c3fbb9a0910e64f030fc2fa648d8cee71634f902e2240fd5e85000d26"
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
