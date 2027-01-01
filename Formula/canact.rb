class Canact < Formula
  desc "Probe an LLM and return host policy: max tools, edit format, XML fallback, JSON repair"
  homepage "https://github.com/canact/canact"
  version "0.16.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.16.0/canact-aarch64-apple-darwin.tar.xz"
      sha256 "f2514d5896cda7cf0e02b662a20eac8abd4ac54fc0e45ea7cba821879057ca9e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.16.0/canact-x86_64-apple-darwin.tar.xz"
      sha256 "6057d95abb0df62755db343ec59b8c4f6f59d0a5c9bf9e11085ba966314c37c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.16.0/canact-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3f54079cc5484601bda36ca2fc1e46a60b82f8704aa115fde8f57236235d4d0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.16.0/canact-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8ba5f632edb255e61bfc69b4eb58dd2c4c493aa8390e8535eb82c445b5a86537"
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
