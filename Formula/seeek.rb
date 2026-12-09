class Seeek < Formula
  desc "A yazi-like terminal explorer for S3"
  homepage "https://github.com/ike-forge/seeek"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.1/seeek-aarch64-apple-darwin.tar.xz"
      sha256 "70eaa0710752c22edfcc3d3bff38152f8a71519edc3ebe9df704816643a25be2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.1/seeek-x86_64-apple-darwin.tar.xz"
      sha256 "f99f104238e0a0ad37678f530ba899f1a8dff5484cc74f8da8653194a5940dc1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.1/seeek-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8884ca886efc41db3ce0395ea1c5b96f15619e0420c5de3945929fa18ece1da2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.1/seeek-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "65220a58a5e403a90bddc3eebccbe57ff71072f2045e50e1810ea03a7cda6f4e"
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
      bin.install "seeek"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "seeek"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "seeek"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "seeek"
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
