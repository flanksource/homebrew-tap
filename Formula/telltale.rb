# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.87"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.87/telltale_darwin_arm64.tar.gz"
      sha256 "4ace2744412153c3c553c73e95cd7f400b62ab33db3362c7940bcabfb825b346"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.87/telltale_darwin_amd64.tar.gz"
      sha256 "854a1e0cbe933da1020b49b305944a30f0744e80bfddc5fa996fea1444f4e45c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.87/telltale_linux_arm64.tar.gz"
      sha256 "9b3d0cf7ea9d59affd693be2556a7e95032ba01b5058d6c3ca58f6407cd22bfd"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.87/telltale_linux_amd64.tar.gz"
      sha256 "168a3789476db8b527cbcc39eb2f7e8df5ae345ef5fd991a9742128257e1916c"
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
