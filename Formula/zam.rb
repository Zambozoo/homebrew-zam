class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.24"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "1a923f0107a12b6b4f3c75ecc450939bb94c985305c9715a28d9f22d3959d0ff"
  when "darwin-arm64" then "248965d9249bfe721b05a2598b517481c13a0ff67e4bfbe88bc5fd1f373a193f"
  when "linux-amd64"  then "4c430a4cce0e2af87e6fd7e371488375941b0b667e3579f93ebed2473e63a0a3"
  when "linux-arm64"  then "e830adde0ce06ddc56648ebc146da392c94928856ee3f01156d778b9576a8c11"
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
