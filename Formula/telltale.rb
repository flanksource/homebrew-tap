# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.84"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.84/telltale_darwin_arm64.tar.gz"
      sha256 "9c880c8e74a8d8071a5c69a5a272f7cec4690fcd404c2adf7ce70df9e3266abd"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.84/telltale_darwin_amd64.tar.gz"
      sha256 "e0b4888c73298329d4da611abc5bc5ba12f5f4bfd55bcc5fc47782b3fb73ad86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.84/telltale_linux_arm64.tar.gz"
      sha256 "13c0abc59a314ce5a0958c6baff6e06d06682e15d20af62a0d4cbd88510afc9f"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.84/telltale_linux_amd64.tar.gz"
      sha256 "2cc5dda30b52dddfaab15833c3e70f603f4346ce0eb101236fb323237285cc9d"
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
