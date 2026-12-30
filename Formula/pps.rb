class Pps < Formula
  desc "Official command-line interface for PROJECT-PS"
  homepage "https://github.com/PROJECT-PS/PPS-CLI"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PROJECT-PS/PPS-CLI/releases/download/v0.10.0/pps_v0.10.0_darwin_arm64.tar.gz"
      sha256 "042dedea99fa8bb2dbe79cf8985f02c554ef2bd6a3eee12ce0aaf8d016f17b23"
    else
      url "https://github.com/PROJECT-PS/PPS-CLI/releases/download/v0.10.0/pps_v0.10.0_darwin_amd64.tar.gz"
      sha256 "799777499c4f10166ee7d2321d026e82530d189e6f2f10024fee7d66d756db2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PROJECT-PS/PPS-CLI/releases/download/v0.10.0/pps_v0.10.0_linux_arm64.tar.gz"
      sha256 "419062744db91312f6c388d177c6e82894a4aa05875d06dfc695cece09418bda"
    else
      url "https://github.com/PROJECT-PS/PPS-CLI/releases/download/v0.10.0/pps_v0.10.0_linux_amd64.tar.gz"
      sha256 "66f88fade9fd6fedb04afe9162d5c845531d7a1d395305386653a96c63abbe2c"
    end
  end

  def install
    bin.install "pps"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pps --version")
  end
end
