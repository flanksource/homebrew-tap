# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.72"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.72/telltale_darwin_arm64.tar.gz"
      sha256 "30ff64e27997f8f4bf5a84a9fd3abda269e9fa769003f8ca19f0044b4c117d9e"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.72/telltale_darwin_amd64.tar.gz"
      sha256 "de1db3a66942c669e219d8f73fe41337eb90137671c5d892016039a40775457b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.72/telltale_linux_arm64.tar.gz"
      sha256 "c0b4ed159bc4f1bcb84359815277b8e3b8c916a48d2ad8aa4860c862c74444a9"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.72/telltale_linux_amd64.tar.gz"
      sha256 "1b36c14fce9ecc6ffe2cfc68765eb3133968af8703e5d9d6b25ae74dcffeef43"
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
