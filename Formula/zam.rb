class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "1.1.0"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "dda60d90a1d31d8d1879f27f10af73e57c21d2e7814144597afa402f3c34b3f9"
  when "darwin-arm64" then "af93769058d485af22b25a5a38af44b03b87763d52a5ab57a72a9bce1597fcef"
  when "linux-amd64"  then "2e313d9c316e75f7ebcba26c30b44801fe316f89fbac64efb26d4c261cbbfbed"
  when "linux-arm64"  then "61354a880086ebf023b24f32849628944a12dbb2a19c72b7157b9fbf3c0f0283"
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
