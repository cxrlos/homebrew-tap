class Ratatoist < Formula
  desc "A keyboard-first terminal client for Todoist"
  homepage "https://github.com/cxrlos/ratatoist"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.6.0/ratatoist-aarch64-apple-darwin.tar.xz"
      sha256 "86421f331bb22cf931e62e378e113203615af118594dfe69094d872830d56e94"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.6.0/ratatoist-x86_64-apple-darwin.tar.xz"
      sha256 "fb42299d94844ba5c606ace0ff719d1faa002e53c73c59133ebfb1b7bbf69560"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.6.0/ratatoist-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "16b9db166a7ee04de06552ed9bb5daa8384d61b6b2d2de4916f3cac769de33c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cxrlos/ratatoist/releases/download/v0.6.0/ratatoist-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "790b6ed205b839e02b6499baf1b687c4508c1518ff62254f2907476479a16548"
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
