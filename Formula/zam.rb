class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.23"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "5e23f226b0c80baa4f8afd6b02b3929a1a27e408aa0c94e412436a5a24a87ae8"
  when "darwin-arm64" then "6f16e931a6e3dceaa9204f926b85465b93255e16f6720bd5cbbca094de3745bf"
  when "linux-amd64"  then "c95b01d7fcb9268a0a35b560b454713210efd1091ab4d7bc2d637d57d78f650c"
  when "linux-arm64"  then "bfcf40345b6990938927be193e8dd79c39e872a94a1a99018f21b1d9db3a0db4"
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
