class Ratatoist < Formula
  desc "A keyboard-first terminal client for Todoist"
  homepage "https://github.com/cxrlos/ratatoist"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.9.0/ratatoist-aarch64-apple-darwin.tar.xz"
      sha256 "f9d57c514a3b1af2c8c13e66d995d525a57a492af708c782972bbdd4e1dea719"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.9.0/ratatoist-x86_64-apple-darwin.tar.xz"
      sha256 "d415ada6c355749481ddb9f6da8c964da8d41ee11fc80cf96202e5ae1b97e237"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.9.0/ratatoist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7dbb5739c5e7fc2b9f8c9fbeb3de3f6ca99154056e7edaa9a806265786916b96"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.9.0/ratatoist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b830db86bb22173964315d19b805b782534b400d5f6686d39b34692abd66800c"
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
