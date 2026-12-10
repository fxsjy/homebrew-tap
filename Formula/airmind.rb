class Airmind < Formula
  desc "Zero-dependency Zig + Apple Metal GPU inference engine and local coding agent"
  homepage "https://github.com/fxsjy/AirMind"
  url "https://github.com/fxsjy/AirMind/releases/download/v0.3.2/airmind-v0.3.2-arm64-macos.tar.gz"
  sha256 "023c7c5010c566d23b7e0e6232993ae85f2b308288860eeefa657a261e87ca04"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "airmind"
    doc.install "README.md", "LICENSE"
  end

  def caveats
    <<~EOS
      Run `airmind` (CLI agent), `airmind ui` (local Web UI), or `airmind serve`
      to auto-detect your Mac's unified memory and download Qwen4-35B-A3B into ~/.airmind/models:
        - <=18 GiB RAM -> UD-IQ2_XXS (2-bit, ~21 GiB) + vision mmproj + DFlash2
        - >=24 GiB RAM -> UD-IQ4_XS (4-bit, ~30 GiB) + vision mmproj + DFlash2

      Optional mirror override:
        HF_ENDPOINT=https://hf-mirror.com airmind setup
    EOS
  end

  test do
    assert_match "airmind 0.3.1", shell_output("#{bin}/airmind --version")
    assert_match "AirMind", shell_output("#{bin}/airmind --help")
  end
end
