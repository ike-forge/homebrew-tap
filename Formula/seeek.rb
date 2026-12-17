class Seeek < Formula
  desc "A yazi-like terminal explorer for S3"
  homepage "https://github.com/ike-forge/seeek"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.2.0/seeek-aarch64-apple-darwin.tar.xz"
      sha256 "9b1a5da9216794e18aa25bb0e0552db3b5c089a2e53cd9b4dcab447f35025ecb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.2.0/seeek-x86_64-apple-darwin.tar.xz"
      sha256 "080fbcfed27c94c39e978d76418fe52d5c7542e3fee93e9ba39028a295b7de7b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.2.0/seeek-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "38d03f1ab79bcf101e3074ac2b9bb6da1b59f5d43cbc9916657eaf28fbffaf78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.2.0/seeek-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b40d0da4c1510f232255237b024acef84127c5582bfe1a74b5b7ae888accdb6d"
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
