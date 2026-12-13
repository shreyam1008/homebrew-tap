class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.9.0/protopeek_0.9.0_osx_arm64.tar.gz"
      sha256 "a1a995cb9bab817d95c0610dfa73300e6584ce64a1c7ab5513d500b5a96df0ce"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.9.0/protopeek_0.9.0_osx_x86_64.tar.gz"
      sha256 "7bf47b49e70b0156195eb187613f15a3a48b821f384a7f082180a1bc48bb8244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.9.0/protopeek_0.9.0_linux_arm64.tar.gz"
      sha256 "784ef9ed027e5a9072f2d38bfb9ecdbbd381f30279430bc6314a95a7c11a2ab4"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.9.0/protopeek_0.9.0_linux_x86_64.tar.gz"
      sha256 "e4eaa60ab3801eec9ce1595966143189fda2af4cdf69432e0bfceb0eff8c9929"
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
