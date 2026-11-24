class Vimify < Formula
  desc "One vim-style keymap and theme for your CLI and TUI tools"
  homepage "https://github.com/ike-forge/vimify"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/vimify/releases/download/v0.6.0/vimify-aarch64-apple-darwin.tar.xz"
      sha256 "4f49d983696f37e18f9d6d9aa76188cd535dd04f25059a1b57695d796835d8d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/vimify/releases/download/v0.6.0/vimify-x86_64-apple-darwin.tar.xz"
      sha256 "3e23026e59d65cc93207d9682d0dd1d41f02a2cc72fcf371b21438f1d50f77a8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/vimify/releases/download/v0.6.0/vimify-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9ae298f5d183e1d159beee5cde31cbd7f80304a608e5641077a28b08f91fc73f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/vimify/releases/download/v0.6.0/vimify-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1d0aaf6800d210b0bc47f2fc6fbeecf0735d412347669e81791c2230d8697625"
    end
  end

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
      bin.install "vimify"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vimify"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vimify"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vimify"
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
