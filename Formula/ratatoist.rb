class Ratatoist < Formula
  desc "A keyboard-first terminal client for Todoist"
  homepage "https://github.com/cxrlos/ratatoist"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.10.0/ratatoist-aarch64-apple-darwin.tar.xz"
      sha256 "600d8362bf6eea4c6fbf24b7953e3021a0b01c217bd0f9008ee723d550951a18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.10.0/ratatoist-x86_64-apple-darwin.tar.xz"
      sha256 "22f634e18866f0b12b31bd85b454790a42752ed6e84d045688b02e9c00476107"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.10.0/ratatoist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6744cbb792c084e053960932cf14503d56ca790b11ebe070a0ea93ef25464451"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.10.0/ratatoist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e3940d1501e9d6eef7ee5d9b6a83f73070edd12e9a0a31efddbfd8bd2b0d996e"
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
