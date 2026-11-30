class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.19"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "ab4782a7273584246b87cede38fdfc413ee1bccbfc710ab101ea79f7ac734273"
  when "darwin-arm64" then "c3e0a1b9ce7b9fbabb74b3dba9355948508d4c33c76a6212efb4d31a6ee2c4fb"
  when "linux-amd64"  then "d0c7b9a6a57e51e0d1f5c15b35ccce1e6122361351a55cf3d387b63e2d24b0e9"
  when "linux-arm64"  then "c351c2ad50c6c62260620e13892b151978812b137cbd0d66dcb4d1985e53debf"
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
