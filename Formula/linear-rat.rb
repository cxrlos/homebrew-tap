class LinearRat < Formula
  desc "A fast, keyboard-first terminal client for Linear"
  homepage "https://github.com/cxrlos/linear-rat"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/linear-rat/releases/download/v0.4.0/linear-rat-aarch64-apple-darwin.tar.xz"
      sha256 "9496869776b30c67c91c3fa4448785427aa528b2ac42829b4c973f4a150429a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/linear-rat/releases/download/v0.4.0/linear-rat-x86_64-apple-darwin.tar.xz"
      sha256 "5eb2490bd0dea5291db7cd4e516389167bfe8fa1f5a9a18f5c3cad92d6a7a664"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/linear-rat/releases/download/v0.4.0/linear-rat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "58e51512dda2808e2985a0b734f4b029ee83ecf69c90ccce148e748fb0ff150b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/linear-rat/releases/download/v0.4.0/linear-rat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3369030bc86899dea5c61d25dd0e1c0ba4b8d25710646ab83b2fd474e3a5ef0e"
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
      bin.install "lrat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lrat"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lrat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lrat"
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
