class Ut < Formula
  desc "UploadThing CLI — manage your files from the terminal"
  homepage "https://github.com/daikiejp/uploadthing-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/daikiejp/uploadthing-cli/releases/download/v0.1.0/ut-macos-arm64.tar.gz"
      sha256 "cba4734847aa622b3a4d4ba7d1bbac262bff13bd95f3c6457662c1c6b3955d2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/daikiejp/uploadthing-cli/releases/download/v0.1.0/ut-linux-arm64.tar.gz"
      sha256 "f9feac2775622291046c0f320cd99f8ce94985302da73a2ee7659287adb96069"
    else
      url "https://github.com/daikiejp/uploadthing-cli/releases/download/v0.1.0/ut-linux-x86_64.tar.gz"
      sha256 "d3f29f9855ea038714e5604052dd52ce884c9e57196054c8c54a55e0c97ecbee"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
    os   = OS.mac? ? "macos" : "linux"
    bin.install "ut-\#{os}-\#{arch}" => "ut"
  end

  test do
    system "\#{bin}/ut", "--version"
  end
end
