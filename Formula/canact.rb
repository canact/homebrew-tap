class Canact < Formula
  desc "Probe an LLM and return host policy: max tools, edit format, XML fallback, JSON repair"
  homepage "https://github.com/canact/canact"
  version "0.15.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.15.0/canact-aarch64-apple-darwin.tar.xz"
      sha256 "9a79cc6ab43e483dc4dc608121f15b24d628c872d12ee0ef2834b7e486a4f718"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.15.0/canact-x86_64-apple-darwin.tar.xz"
      sha256 "9f94f468c5878fd5e87b3113f0b48e13693775d54d0c3c269a3c0d7c802069b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.15.0/canact-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b18d07d69056776c778b79614e3be7c7a609bb52e32450b2f294ed7a13cb6d8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.15.0/canact-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "05e8e57e70e01318914bf5fd1da3707561d67310abe521b3b82e7a9f095131a9"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "canact"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "canact"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "canact"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "canact"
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
