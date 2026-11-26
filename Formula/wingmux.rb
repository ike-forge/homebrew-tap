class Wingmux < Formula
  desc "Tmux-native control centre for supervising coding agents across repositories and worktrees"
  homepage "https://github.com/ike-forge/wingmux"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.4.0/wingmux-aarch64-apple-darwin.tar.xz"
      sha256 "2725bb92a0953bb18c946446d74e3c0a920adb306fd523a086ac0ad978228fca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.4.0/wingmux-x86_64-apple-darwin.tar.xz"
      sha256 "3bbe9a7b6291bdbdc3b455acf8b8e02c435ede838c66b9f56ee60181df953406"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.4.0/wingmux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da19d0c6f853df1c5957f5fd796c5d49a4f722be11231bbd77965f699eb9dbff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ike-forge/wingmux/releases/download/v0.4.0/wingmux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0a7e61f8e16658dd493d680300ce70ed3c6de14a0bf3a000f18a02b2ea832b61"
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
