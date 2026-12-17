class Wingmux < Formula
  desc "Tmux-native control centre for supervising coding agents across repositories and worktrees"
  homepage "https://github.com/ike-forge/wingmux"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.6.0/wingmux-aarch64-apple-darwin.tar.xz"
      sha256 "f031e720d7f6ee7849b1f497d065ea68d933d6bceae88b903fc6a238dddd81d5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.6.0/wingmux-x86_64-apple-darwin.tar.xz"
      sha256 "69d311d1eb44a6074cfbf63e7399c0c0c6edf0b9dbdae3f1229b40cad46a9d4b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.6.0/wingmux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9f1b508e142a247bc8b99a9285bb21314879e1c98b7873cdf4618b6ca38398ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.6.0/wingmux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "283ce5527589578c9a110f4f28ebd77b7371dfbe2633e1cda954b5c3c82c5df9"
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
      bin.install "wing", "wingmux"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wing", "wingmux"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wing", "wingmux"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wing", "wingmux"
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
