# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.77"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.77/telltale_darwin_arm64.tar.gz"
      sha256 "8a94b1ff559a2f2025cd99faad6cfea178ec535f9e01a514342ce843db96297b"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.77/telltale_darwin_amd64.tar.gz"
      sha256 "cccf1a26771f7857f062443a12172d4d20ad0be9cc93b0b5577924b10b901985"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.77/telltale_linux_arm64.tar.gz"
      sha256 "1fae3b0d2d126cfc6186452abbd71d51cfa500abdc475bf8fc778bdbdcede7f6"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.77/telltale_linux_amd64.tar.gz"
      sha256 "107d4c94898055feff5dd421ec891a13bd1fc02434a02cd38fd10373eb6c3532"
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
