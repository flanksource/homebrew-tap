# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.83"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.83/telltale_darwin_arm64.tar.gz"
      sha256 "15d8bb1a4d74ced97b4c1579b200f2555e6048ace59886cea9861a4f0bbe74c8"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.83/telltale_darwin_amd64.tar.gz"
      sha256 "455e84c329f4acef6d47ef927327ff68eef4a19c1ae50f66e22af2c25ee0f779"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.83/telltale_linux_arm64.tar.gz"
      sha256 "4eb48e1fee081c2de4d44a77307e74345247ef09d0b477a152a6b0ec1e7aa881"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.83/telltale_linux_amd64.tar.gz"
      sha256 "d8e7ca72abb602034fa7e5286bec3b93678d93907e282910f38dc77772978ab2"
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
