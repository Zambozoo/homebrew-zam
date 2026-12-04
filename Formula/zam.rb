class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.21"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "5480d11a0b257c3531a4df3236b794e3203173c26abc3ec5b7efa1153e6c242d"
  when "darwin-arm64" then "95eed6d77e67db8900dfda9b213f50a2fb5923e66fec5cd540ae097bbb5da9be"
  when "linux-amd64"  then "862c5ba2f9ce1ac51d1cbbfdc86c4d28c39aae8c6f7987e4e585ee4c695b6d5d"
  when "linux-arm64"  then "3830245c28ecfdb954388060fbd9fde5ef17ab42e97a40af52dec2e38077d671"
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
