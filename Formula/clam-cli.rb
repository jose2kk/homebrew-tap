class ClamCli < Formula
  desc "Manage multiple Claude Code profiles"
  homepage "https://clam.jose2kk.com"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jose2kk/clam/releases/download/v0.1.0/clam-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4729df7fd2581ca77870f53eae058adfe4787d80d2f7156cf56404d8b697f41b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jose2kk/clam/releases/download/v0.1.0/clam-cli-x86_64-apple-darwin.tar.xz"
      sha256 "cacc868f709d20ef8f70d4c7d60cdaf2a27b45baa12fba95622b926116aca4c1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/jose2kk/clam/releases/download/v0.1.0/clam-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "09849729873d4bc0da996469bbc218b1684cc20a485f45beb15a6fc25eb70358"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jose2kk/clam/releases/download/v0.1.0/clam-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1750c07d62cb80e72a561b39dd1a2dd250aa105ec3b6fb58c95b5c6398ae8602"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "clam" if OS.mac? && Hardware::CPU.arm?
    bin.install "clam" if OS.mac? && Hardware::CPU.intel?
    bin.install "clam" if OS.linux? && Hardware::CPU.arm?
    bin.install "clam" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
