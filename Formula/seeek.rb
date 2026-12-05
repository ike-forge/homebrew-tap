class Seeek < Formula
  desc "A yazi-like terminal explorer for S3"
  homepage "https://github.com/ike-forge/seeek"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.0/seeek-aarch64-apple-darwin.tar.xz"
      sha256 "450e6a1cebcfb7185b2fd619e0b497e5384d82f6d9a298a34bedf2e32f9130ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.0/seeek-x86_64-apple-darwin.tar.xz"
      sha256 "c826ca559ac3b8f6c7ab772a5e1a472a7dc69082c8af9b25d867ed797b7e6cf9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.0/seeek-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f3775545f3135b855d0acc4486b62d0f7240dfa1a1b8f8a69024548687ae1254"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/seeek/releases/download/v0.1.0/seeek-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f73e94ca4017d9cce3de126cc9c18defb2496687171f20cdd6aeb960be8f2203"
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
