class Lazydb < Formula
  desc "A terminal UI for PostgreSQL and Cassandra"
  homepage "https://github.com/ike-forge/lazydb"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.6.0/ld-app-aarch64-apple-darwin.tar.xz"
      sha256 "9c678c126ba851845495a2e22353d0fb6d6983a816cd6caaa15bd1e1a97dcc55"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.6.0/ld-app-x86_64-apple-darwin.tar.xz"
      sha256 "d31752419e2fc5a1341207403afc19524627a6261af57d3df1cbf0ab7c0756d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.6.0/ld-app-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ce065d9dc710077e39d64029b07399f1aadfb1659c58f0a9af12db8c5a0f049d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/lazydb/releases/download/v0.6.0/ld-app-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7ac959d8092be1da768b1b84527c978a12740cc3fa8ae62b629929016298c9ec"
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
