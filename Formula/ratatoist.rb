class Ratatoist < Formula
  desc "A keyboard-first terminal client for Todoist"
  homepage "https://github.com/cxrlos/ratatoist"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.7.0/ratatoist-aarch64-apple-darwin.tar.xz"
      sha256 "d7c5326819c5621601f3d0e9bc8f65f304830b5fe04a42beef2049696eaae365"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.7.0/ratatoist-x86_64-apple-darwin.tar.xz"
      sha256 "15eac392aa3d7da8e499c3ef8c1a69381f2b22de2e856dd6cce7606953e2527a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.7.0/ratatoist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bfda3041805d58d498464cb68e2c5637336b2c9ea1f65eac0471e44837d3ac32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.7.0/ratatoist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2444d7d22183aea8ae60be6e7776915209704532f4a96e5151d38f3a6d173373"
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
