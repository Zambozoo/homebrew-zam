class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.22"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "8add5cc022f8d12dca5a77b2691e9698ae422aa67d90a31f6751b087d717e73e"
  when "darwin-arm64" then "9f912760c5fbef4cf025021b614f0982b4fceecc186e31c4b183adae0ae598bb"
  when "linux-amd64"  then "d3ae6455276e323d1f2244c09c31d71dd91dc2d899d6cf4d6b3d0f8eb52fb3b3"
  when "linux-arm64"  then "6b01d838e37998a13934ad2457aacfd56388a43d23812e945eac4db4c70bb325"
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
