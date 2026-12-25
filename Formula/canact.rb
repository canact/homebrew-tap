class Canact < Formula
  desc "Probe an LLM and return host policy: max tools, edit format, XML fallback, JSON repair"
  homepage "https://github.com/canact/canact"
  version "0.13.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.13.0/canact-aarch64-apple-darwin.tar.xz"
      sha256 "ba2dd801b4f3c85e49a0ffa8cee763781168c58817e11aee40da61fea51d7201"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.13.0/canact-x86_64-apple-darwin.tar.xz"
      sha256 "b332bcc48eda3206edf7af80f3687c786d50195754cf4cedd742b3097a02fd58"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.13.0/canact-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e6be3682810094485557160c738ef604611b50d8d3a567b9b3b561258eb6facf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.13.0/canact-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "51c3dfd2286c7b4b211424233a3fb05436895eef59eb0cd07fde5db8999ae56f"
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
