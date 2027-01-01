class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.13.0/protopeek_0.13.0_osx_arm64.tar.gz"
      sha256 "08bb94ef936e950d938c98662129161d2e78200d2618de01ddbad2cb5e9268d3"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.13.0/protopeek_0.13.0_osx_x86_64.tar.gz"
      sha256 "f83cafb22bac094bbfd47d2e75a99fe48da57c8fb419cfed5036e8188262e0c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.13.0/protopeek_0.13.0_linux_arm64.tar.gz"
      sha256 "3c8ec350ffaada5531a9d0c1da6603a1248e53a5429c3f14ffae84f4c6d372fc"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.13.0/protopeek_0.13.0_linux_x86_64.tar.gz"
      sha256 "3b2774bcc499e903ef9153e71d1a7c1a0dcb9b8dd15ee1f887016b99cfa7345e"
    end
  end

  def install
    bin.install "protopeek", "pp"
    man1.install "man/protopeek.1", "man/pp.1"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/protopeek -version 2>&1")
    assert_match "v#{version}", shell_output("#{bin}/pp -version 2>&1")
    assert_match "aria2 version", shell_output("aria2c --version")
  end
end
