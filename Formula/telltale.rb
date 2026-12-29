# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.70"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.70/telltale_darwin_arm64.tar.gz"
      sha256 "b67f42a85cca10bd751dbd8bb9b7386d176a8e05d10b9333db90eae4cb5c0863"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.70/telltale_darwin_amd64.tar.gz"
      sha256 "46e5d43a3a2b8c5feac4c819edb450acd6d2540cc1032bb6824e0ab6e215ddbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.70/telltale_linux_arm64.tar.gz"
      sha256 "8f4a3d73eea8c241d74f4a78736344745d4254a0c594791556a0bb62f350c243"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.70/telltale_linux_amd64.tar.gz"
      sha256 "f8353c1b9e8d5794767d0cb0f04131f18adff5002a5b229b526116d6da8e73fd"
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
