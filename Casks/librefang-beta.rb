cask "librefang-beta" do
  arch arm: "aarch64", intel: "x64"

  version "26.12.32189"

  on_arm do
    sha256 "e6aa32d068617c1759aacf937043c272b3e515648e2ef762386514cbce3b6c4f"
  end
  on_intel do
    sha256 "b1a4feaa064a901fe83fbb654822e0d25c3deb6cc428027483f6f0fea5f7e0b1"
  end

  url "https://github.com/librefang/librefang/releases/download/v2026.12.18/LibreFang_#{version}_#{arch}.dmg",
      verified: "github.com/librefang/librefang/"
  name "LibreFang (beta)"
  desc "Community-Maintained Agent Operating System written in Rust (beta channel)"
  homepage "https://librefang.ai"

  conflicts_with cask: ["librefang", "librefang-rc"]

  depends_on macos: ">= :ventura"

  app "LibreFang.app"

  zap trash: [
    "~/Library/Application Support/ai.librefang.desktop",
    "~/Library/Caches/ai.librefang.desktop",
    "~/Library/Preferences/ai.librefang.desktop.plist",
  ]
end
