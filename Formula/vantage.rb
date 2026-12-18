class Vantage < Formula
  desc "Beautiful local Markdown viewer with live reload and Git awareness"
  # Installs two binaries: the  server and the  CLI.
  homepage "https://github.com/mschulkind-oss/vantage"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.14.0/vantage_0.14.0_darwin_arm64.tar.gz"
      sha256 "99db353a740e08a08f06787fbdbc97bf39814000797137df475f8e647442a72a"
    end
    on_intel do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.14.0/vantage_0.14.0_darwin_amd64.tar.gz"
      sha256 "762ba089a0c83bfbf9c50a3dc11e1c525a049a4c527c8e5ca0538125e2ff3490"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.14.0/vantage_0.14.0_linux_arm64.tar.gz"
      sha256 "13b4130de528629557cbd719649f2ea436c2198cc41a4e2edba9fa9ed506905b"
    end
    on_intel do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.14.0/vantage_0.14.0_linux_amd64.tar.gz"
      sha256 "4ab7cee092579c57a61108a29e827c9b8c5bf5666cbe3857c8447db1e6d64b77"
    end
  end

  def install
    bin.install "vantage"
    bin.install "vantage-check"
  end

  test do
    assert_match "vantage-md, version", shell_output("#{bin}/vantage --version")
    assert_match "vantage-check 0.14.0", shell_output("#{bin}/vantage-check --version")
  end
end
