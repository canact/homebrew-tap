class Canact < Formula
  desc "Probe an LLM and return host policy: max tools, edit format, XML fallback, JSON repair"
  homepage "https://github.com/canact/canact"
  version "0.13.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.13.1/canact-aarch64-apple-darwin.tar.xz"
      sha256 "a73ae79b9389a4a2b8cfb47d40fe541196764525b6ef99188d034d69269f8e3e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.13.1/canact-x86_64-apple-darwin.tar.xz"
      sha256 "aff1032ae00529128b3b27295346dd6ab0bcfd15dd7aec7bc6a1e7fc6ee114c5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/canact/canact/releases/download/v0.13.1/canact-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cd2b7050a22b6144cb3c135df26535d8c197ae1b943914f7126b819263dd827c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/canact/canact/releases/download/v0.13.1/canact-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c275c67a786f3391923269de2f52994ad9993d3953a2021065d2b608b813d18e"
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
