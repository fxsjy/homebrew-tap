class Airmind < Formula
  desc "Zero-dependency Zig + Apple Metal GPU inference engine and local coding agent"
  homepage "https://github.com/fxsjy/AirMind"
  url "https://github.com/fxsjy/AirMind/releases/download/v0.1.6/airmind-v0.1.6-arm64-macos.tar.gz"
  sha256 "53adf4221a9f66670c6bbfdedc3b563eef900a8f3e35621000458c3a5c704506"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "airmind"
    doc.install "README.md", "LICENSE"
  end

  def caveats
    <<~EOS
      Run `airmind` (or `airmind setup`) to auto-detect your Mac's unified memory
      and download the recommended Qwen4-35B-A3B model shards into ~/.airmind/models:
        - <=18 GiB RAM -> UD-IQ2_XXS (2-bit, ~21 GiB) + vision mmproj + DFlash2
        - >=24 GiB RAM -> UD-IQ4_XS (4-bit, ~30 GiB) + vision mmproj + DFlash2

      Optional mirror override:
        HF_ENDPOINT=https://hf-mirror.com airmind setup
    EOS
  end

  test do
    assert_match "airmind 0.1.6", shell_output("#{bin}/airmind --version")
    assert_match "AirMind", shell_output("#{bin}/airmind --help")
  end
end
