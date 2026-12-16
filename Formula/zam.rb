class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "1.0.0"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "8c44dd7f57d5c5199d5a183b9100e7a6c68b821f4521722e989b6d006b3ac3d7"
  when "darwin-arm64" then "45deaa289c5ab1cb71a3fcd7f2ea051c4f266f72d89069fdfe432cf5a17d61c5"
  when "linux-amd64"  then "42349ab4b502244892dd9305bc170f0503f905e6c998701fd9b6a7bd79e6481d"
  when "linux-arm64"  then "edc50101176e94861eb365edfb95973073ef7e5d84f85db5347127af7ca68fdc"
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
