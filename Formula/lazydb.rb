class Lazydb < Formula
  desc "A terminal UI for PostgreSQL and Cassandra"
  homepage "https://github.com/ike-forge/lazydb"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.5.0/ld-app-aarch64-apple-darwin.tar.xz"
      sha256 "464c7e77660668933bd54472df1e17df5a85d258b21e80112a02572b64079e67"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.5.0/ld-app-x86_64-apple-darwin.tar.xz"
      sha256 "4aa26c7cc890392d21bdddcced0fca578fa24a52c3354ab5e54ee629cc985d28"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.5.0/ld-app-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6f38989653923cd1763248f01dd480f7968760d6149510fbd99bd51f8650f113"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.5.0/ld-app-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "56caaa097753021124b8170ad6c0e552a2fcee0171a4eccaad697c7ed4c00916"
    end
  end
  license "0BSD"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lazydb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lazydb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lazydb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lazydb"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
