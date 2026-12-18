class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.11.0/protopeek_0.11.0_osx_arm64.tar.gz"
      sha256 "821686eb31401e61a2052507eec1f7e9fc2dda36389baf755bf04b7b1584041f"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.11.0/protopeek_0.11.0_osx_x86_64.tar.gz"
      sha256 "e7467a66cf4f82208471d052e1357e7c4ce1524c986ca7f01c3138d62f742747"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.11.0/protopeek_0.11.0_linux_arm64.tar.gz"
      sha256 "1cda92160d301afb7316a6f018fef6211d0faeffdc297de80ac4998267df14ba"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.11.0/protopeek_0.11.0_linux_x86_64.tar.gz"
      sha256 "1547a9867bd47f7b6896504f55969c01529eb4c71c4abbec915853f010ccdb01"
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
