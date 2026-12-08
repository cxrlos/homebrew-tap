class Ratatoist < Formula
  desc "A keyboard-first terminal client for Todoist"
  homepage "https://github.com/cxrlos/ratatoist"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v1.0.0/ratatoist-aarch64-apple-darwin.tar.xz"
      sha256 "ad23853af8adc90f5a0ca137d9afaefc563e76513a181a609c20b13b894e6e2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v1.0.0/ratatoist-x86_64-apple-darwin.tar.xz"
      sha256 "9ca39c064d44140e397c65d1fa2deaa8dd5e610db1a346f7fc08ea18d762fe1a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v1.0.0/ratatoist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d85a825d5f296b3e6b1341bb5cf2b9e3a05d5650d1b07a64a20a78e45dc55058"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v1.0.0/ratatoist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8079e763bc47676e300aa23b809e91d7855f63d815cdb0fdcc316f6070e9e6bc"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "ratatoist"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ratatoist"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ratatoist"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ratatoist"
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
