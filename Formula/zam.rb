class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.20"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "898f2265f40ecfa38d4a64e788ad6b704d756504241014b5484e1b87e5152d05"
  when "darwin-arm64" then "537165c87f3d8316b8657fcfa7d1973cfef4f61f822b981fc7cb1f888c0efabb"
  when "linux-amd64"  then "a59a25a14f81e5acddb2ec9bdcc4a60e6add401f09a1126b2a9a45c2cfa05c89"
  when "linux-arm64"  then "0ed2ad74068ec30b7342aa68746f8b7960e332ef8620ee6cccc7c152bb895f05"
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
