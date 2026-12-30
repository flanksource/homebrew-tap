# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.82"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.82/telltale_darwin_arm64.tar.gz"
      sha256 "bb7676a4fdd9c3f860c7cdeb130b60037f04c7b7ebf233dc069e067737d80550"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.82/telltale_darwin_amd64.tar.gz"
      sha256 "134e6a7cc765ce65f050c7b43817994a0530bad34dc54fb917c7882efa043d61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.82/telltale_linux_arm64.tar.gz"
      sha256 "48195cb0dc22d3c1d04d61c6f662e7c0bb6f32110946eda0cbf4a5a1d22e0560"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.82/telltale_linux_amd64.tar.gz"
      sha256 "6226274404114ad9be395075501c4e647e84b9ce6dcb091bcef29e12f4555d68"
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
