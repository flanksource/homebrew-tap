# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.73"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.73/telltale_darwin_arm64.tar.gz"
      sha256 "f068576cf4bced00de8c798b81fbc387d8ac9c4440455135800c9336080a7860"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.73/telltale_darwin_amd64.tar.gz"
      sha256 "29005cbfd0966f34e55f014e753f25f88b6e4399a88e330475c7c474ffa6bc51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.73/telltale_linux_arm64.tar.gz"
      sha256 "5b37cf6eefeb0ae0d8f3efff490073142ab0453e3c239d593feb335a265818d8"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.73/telltale_linux_amd64.tar.gz"
      sha256 "176c18f109a9fbd0a755dfa2ac5049528152714c225906fd586ceea75a24123f"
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
