class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.10.0/protopeek_0.10.0_osx_arm64.tar.gz"
      sha256 "de0345262ab255046e69f21fd343f11d5a5277664ec61e7ed46994898031c7ed"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.10.0/protopeek_0.10.0_osx_x86_64.tar.gz"
      sha256 "c06e1047c788818423144fcb948d77b88c0ffff20844219c3f888fabc4c19027"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.10.0/protopeek_0.10.0_linux_arm64.tar.gz"
      sha256 "ecd2b6493a1cbdb3ceea5066f3653636fbd3c67a3902d2fb7828086895a18d15"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.10.0/protopeek_0.10.0_linux_x86_64.tar.gz"
      sha256 "6b28e12208325c68684a064b04051b9185e4abd0cff3fcb10e917f2ac2e7adda"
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
