class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.17"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "2357072b3788a0cd3acfa0a11ac48ad6168ecac6d34aaf83c0af230bf1217439"
  when "darwin-arm64" then "a834d7d9c9c499433fb81a9ccd386d10aa101a2fef720b61c74b7ebeb9fadccc"
  when "linux-amd64"  then "44c91d3a8cb7e22ba75efdff9e1aa775a08fd222ceef402b2e53d67021727dd1"
  when "linux-arm64"  then "08d1f12e00c886151256f2c043aa790e5acee38a5fa0a61a2d8afe2bfd47edee"
  end

  depends_on "zig"

  def install
    bin.install "zam"
    pkgshare.install "std", "runtime"
  end

  test do
    assert_match "zam", shell_output("#{bin}/zam --version")
  end
end
