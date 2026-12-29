# Written by the release of flanksource/telltale. A change here is lost with the next one.
class Telltale < Formula
  desc "Trace JVMs, databases and HTTP, and keep secrets that nobody has alone"
  homepage "https://github.com/flanksource/telltale"
  version "0.0.76"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.76/telltale_darwin_arm64.tar.gz"
      sha256 "3f53ddc90b3cc8f60cc6a3354a329a45507b13cc8fa6d4c317ab83953e54ec82"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.76/telltale_darwin_amd64.tar.gz"
      sha256 "01d52cd0c992f9c40b657db8bfc7dc7620bcc14bf1f1db23a77908e3ca060ab5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.76/telltale_linux_arm64.tar.gz"
      sha256 "7cb671cba12da1e557574d50493ce731737468b3daf6217bd666bf2bf29a8baa"
    end
    on_intel do
      url "https://github.com/flanksource/telltale/releases/download/v0.0.76/telltale_linux_amd64.tar.gz"
      sha256 "2066130d6e74077c104075a2249cc430dd1bc7ba15f5e57109c85eb1cf7b8ddb"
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
