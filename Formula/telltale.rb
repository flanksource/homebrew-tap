# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.98"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.98/telltale_darwin_arm64.tar.gz"
      sha256 "36e6032b9205e7453a8ebaa4258dff763da68333274050e540c813da6f051d11"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.98/telltale_darwin_amd64.tar.gz"
      sha256 "94b67a6a0938c94f1a29f32d989c2ff06943f8b7f9ba1f1762e554e93ca0b7a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.98/telltale_linux_arm64.tar.gz"
      sha256 "9760efe9e7a5497bd04f046b80f9589a74926594ff8835c35b046642efb50b9b"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.98/telltale_linux_amd64.tar.gz"
      sha256 "1a8a0b5ba458e79e42adc1d3171512f93722bf661ff50fdfa5371043674d4224"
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
