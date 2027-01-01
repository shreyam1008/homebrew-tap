class Protopeek < Formula
  desc "Local protocol workbench for gRPC, HTTP, and bounded network evidence"
  homepage "https://protopeek.shreyam1008.com.np/"
  license "MIT"

  depends_on "aria2"

  on_macos do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.12.1/protopeek_0.12.1_osx_arm64.tar.gz"
      sha256 "827e8080405d3f5e0609f857043990acc3915d6725b192be69a7879b53b2801a"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.12.1/protopeek_0.12.1_osx_x86_64.tar.gz"
      sha256 "e809712e49301ce8b0f80da530e9af84de7c5213ae9fa3ae88e29cce9a81faa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.12.1/protopeek_0.12.1_linux_arm64.tar.gz"
      sha256 "ce338767d720cc122096ca8ef10de4a968e2e30fdd7152a7c64f3a50241c73b4"
    end

    on_intel do
      url "https://github.com/shreyam1008/ProtoPeek/releases/download/v0.12.1/protopeek_0.12.1_linux_x86_64.tar.gz"
      sha256 "08a814142cb59229285342b5d6c93106875e3387097b5c1a7eec9d0dd12560c0"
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
