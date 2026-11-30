class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.18"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "f0167087963a01ed214f9061a1ccbcefa215f8b292e8600c4fc02781899c0af1"
  when "darwin-arm64" then "54a716b10b5a5d15c9869bfcd4bf98c1945c412a0bd7c61eeb4741c5a8e1f141"
  when "linux-amd64"  then "8939f116da7092133b18948c461bb24832df2eeda034a20b6aa1ff952e8d5aa2"
  when "linux-arm64"  then "2bb23fa1b13400fd266fb16be6627fde5d0f126b49f1c9c90616b11f2cb0b4ab"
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
