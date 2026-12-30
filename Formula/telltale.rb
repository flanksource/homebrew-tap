# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.81"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.81/telltale_darwin_arm64.tar.gz"
      sha256 "37b3dd0d0053fe7d718fb2497101ee118ae22532b73cfbd36e1a5fe1389a30ed"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.81/telltale_darwin_amd64.tar.gz"
      sha256 "5dc0469885b807373d1e621af8445d7220b8722e4ec524990d68952d5bbf8439"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.81/telltale_linux_arm64.tar.gz"
      sha256 "c438b618f400eb9dda08a88ea9c3af8268fcdeff3882456cb559d9a9ae2d299b"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.81/telltale_linux_amd64.tar.gz"
      sha256 "fdc70a9801025affce5a3010569a5137efa91f1de0f39c319489e2066ea9c6dc"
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
