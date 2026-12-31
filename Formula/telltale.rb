# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.93"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.93/telltale_darwin_arm64.tar.gz"
      sha256 "f8ca45d7b848b62443b99c596611e5c40d9f42abd1544aaaf51e50656367b71c"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.93/telltale_darwin_amd64.tar.gz"
      sha256 "d005ebc04276a2ccbe8d833fadfb1176fb58040186d89944de48a3931d1d22a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.93/telltale_linux_arm64.tar.gz"
      sha256 "63f20c7a54c8b93ca0ad5e731b664d175d730942d85727d47cec6b5081f3e9b2"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.93/telltale_linux_amd64.tar.gz"
      sha256 "22ad6864e60f52fc8775485248106f8d44913889f70931e39a26af242e47e00b"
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
