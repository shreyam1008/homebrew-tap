class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.8.0/protopeek_0.8.0_osx_arm64.tar.gz"
      sha256 "8fcac8a844aea08d667739caac718840a8eb1862efb4d658fb9ac8fcfc29e781"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.8.0/protopeek_0.8.0_osx_x86_64.tar.gz"
      sha256 "923aaf8a0bf751fc1f533908a1e5c657c7e84526e69728e55db15b947bcf684d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.8.0/protopeek_0.8.0_linux_arm64.tar.gz"
      sha256 "366eecb699a14056799badc0822ae5d77bc89800cd3a77f41a87c7af2eed4d94"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.8.0/protopeek_0.8.0_linux_x86_64.tar.gz"
      sha256 "e13c69fdfa750d993e73c71676cf3541a6924dfcacbeea0cc849c94815a19737"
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
