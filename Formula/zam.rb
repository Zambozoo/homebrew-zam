class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.15"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "f65964caefe9a7aefd372cecd36d4349012ed9a986cdeb96c1f7c48a711374f3"
  when "darwin-arm64" then "3df0b5e1ff025c0a6adaa0b0c636f47017e7b24d64d548d2cafd78eefaea7d08"
  when "linux-amd64"  then "68b6c19b696b6abdc57963f8da9fc18157ca746842ec9e294002b47d93b84bc7"
  when "linux-arm64"  then "03654509862b474826b6e73752d952d880beb522ef56252eeb570923b2c46719"
  end

  def install
    bin.install "zam"
    pkgshare.install "std"
  end

  def caveats
    <<~EOS
      With zig on the path, zam compiles its runtime for each target, and a
      project's native.files need it:
        brew install zig
    EOS
  end

  test do
    assert_match "zam", shell_output("#{bin}/zam --version")
  end
end
