# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.86"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.86/telltale_darwin_arm64.tar.gz"
      sha256 "265cd55a8dcf828fd250bf2bf91d619207e0ecdcfbf0944d0e854f27cc742cd3"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.86/telltale_darwin_amd64.tar.gz"
      sha256 "c4ea1bc264584418e0a9f048c82e78b3f426cc2e8944670c17e3f4d50626814b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.86/telltale_linux_arm64.tar.gz"
      sha256 "79dab00fa0cb5d9872d4017f3b534dc596c46625ffa7498f97aa8e6a6a252a4a"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.86/telltale_linux_amd64.tar.gz"
      sha256 "471e66bbdbd9da20e9fae1b0400a8f49f6f7f78b1ed66c38591a5dfcacc1715c"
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
