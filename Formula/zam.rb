class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.16"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "0047ba5738af92d08db2bcb816c96c499b884d06516a169e0965ad21d222c4bd"
  when "darwin-arm64" then "c073e48626774edfb1734a8ddeb945b66129544e4d1d57a268f8d454a4552260"
  when "linux-amd64"  then "efe6a15e8522098fa8baf1a085a65b796d4e8b3e1b3a822eb5c4324838d94eb1"
  when "linux-arm64"  then "85cd55f5ff247ede85fa22e4a352e43a524b8b9353065ee492262baedeebe04f"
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
