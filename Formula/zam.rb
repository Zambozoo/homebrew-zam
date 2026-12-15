class Zam < Formula
  desc "The Zam programming language"
  homepage "https://github.com/Zambozoo/zam"
  license "MIT"

  version "0.1.25"

  os = OS.mac? ? "darwin" : "linux"
  arch = Hardware::CPU.arm? ? "arm64" : "amd64"

  url "https://github.com/Zambozoo/zam/releases/download/v#{version}/zam-v#{version}-#{os}-#{arch}.tar.gz"

  sha256 case "#{os}-#{arch}"
  when "darwin-amd64" then "83ecbea28d45d9de950143e2f640042d055b39604fdc43068fb1236ba35eb18f"
  when "darwin-arm64" then "47eef06ac466ad8e74fd24c12d2f4e1a7120d8e16f4dc36f410f3601579d1b49"
  when "linux-amd64"  then "21aefe00b8897cc22bb50d23879203332a61a4411fc5f7d3cdb846f0e3a6d666"
  when "linux-arm64"  then "006d6b32e6c958e82f34a7792dc77f8e10edb2ee5ce482ea1227b3801268e841"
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
