class Airmind < Formula
  desc "Zero-dependency Zig + Apple Metal GPU inference engine and local coding agent"
  homepage "https://github.com/fxsjy/AirMind"
  url "https://github.com/fxsjy/AirMind/releases/download/v0.4.1/airmind-v0.4.1-arm64-macos.tar.gz"
  sha256 "a375dedd92d9e07b10b93e0d4006cd9adf2909fb433642930cffa796c252de1a"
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
        - >=24 GiB RAM -> GSQ-RCO-IQ3_XXS (3.25 bpw, 14.3 GiB GPU, 100.2% BF16 recovery) + vision mmproj + DFlash2

    EOS
  end

  test do
    assert_match "airmind 0.4.1", shell_output("#{bin}/airmind --version")
    assert_match "AirMind", shell_output("#{bin}/airmind --help")
  end
end
