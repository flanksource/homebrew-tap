# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.68"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.68/telltale_darwin_arm64.tar.gz"
      sha256 "928728ef9cb52ae453d78d57f342a29bc9801ef03e719f3d9c723c8e0008c91a"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.68/telltale_darwin_amd64.tar.gz"
      sha256 "37ac3095163dab9780bfccf16b2b16e404ece09f4c6be8f83210b7a014b9c9ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.68/telltale_linux_arm64.tar.gz"
      sha256 "4ef20c6d90ffb38bda3c68b167524126648dd5457022dfc66c2a0ec354ad8b3c"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.68/telltale_linux_amd64.tar.gz"
      sha256 "db4ebc377cf7d23fa07ac3d91b4f149b80ef80199873967ae4d2e26681b3a322"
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
