class LibrefangBeta < Formula
  desc "Community-Maintained Agent Operating System written in Rust (beta channel)"
  homepage "https://librefang.ai"
  license "MIT"
  version "2026.12.18"

  conflicts_with "librefang", because: "both install a \`librefang\` binary"
  conflicts_with "librefang-rc", because: "both install a \`librefang\` binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/librefang/librefang/releases/download/v2026.12.18/librefang-aarch64-apple-darwin.tar.gz"
      sha256 "5cc944888218d05b0bccac83eb4122d8d83ef6fcfb0aaee94098d5b7e312f2e6"
    else
      url "https://github.com/librefang/librefang/releases/download/v2026.12.18/librefang-x86_64-apple-darwin.tar.gz"
      sha256 "f65e75105c3cfa54a00c938141718a20a7b64e8d7ff99a4c63193794c26a11d2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/librefang/librefang/releases/download/v2026.12.18/librefang-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c1881b1607fa0f2d40a5ceda15e0e649d19c962efb8302a8967e2f0664af5b1"
    else
      url "https://github.com/librefang/librefang/releases/download/v2026.12.18/librefang-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a77e6fa06262b40a265001bd37a384180443f0afd77ff6966df4a033a9195145"
    end
  end

  def install
    bin.install "librefang"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/librefang --version")
  end
end
