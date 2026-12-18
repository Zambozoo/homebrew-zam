class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "1.1.1"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "e76ad3bb9b262d1968cf021b02ac317559113dd0b7275b3c96703d08732c9cee"
  when "darwin-arm64" then "45182c2d1d0545c7083fc28c647b5d2e4379acf4dea7f53fe7c719c4dd8300f5"
  when "linux-amd64"  then "d6c6348b44a34e72e1051178bc3f1c9f09fa9bef41b8d4074d8596bc0a00a7f2"
  when "linux-arm64"  then "ab07e0422446d876378a2497ed231f6de7c28cc5dfec0d3e25f06dade3262b78"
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
