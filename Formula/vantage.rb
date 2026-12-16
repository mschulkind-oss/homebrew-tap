class Vantage < Formula
  desc "Beautiful local Markdown viewer with live reload and Git awareness"
  # Installs two binaries: the  server and the  CLI.
  homepage "https://github.com/mschulkind-oss/vantage"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.13.0/vantage_0.13.0_darwin_arm64.tar.gz"
      sha256 "669c5bb2b2fabcd6383f394971b92b4c71a9a06b86de474bbbed660f0a0b22ef"
    end
    on_intel do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.13.0/vantage_0.13.0_darwin_amd64.tar.gz"
      sha256 "e5b34245ea8d55002e4e9df8bd7ab7ebc4c4c525a2cdb31254d771c2ca98ea15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.13.0/vantage_0.13.0_linux_arm64.tar.gz"
      sha256 "ba7f3330968a41a67648cea296f710011eee078ac7bae2a8a77ef2c2d918eef2"
    end
    on_intel do
      url "https://github.com/mschulkind-oss/vantage/releases/download/v0.13.0/vantage_0.13.0_linux_amd64.tar.gz"
      sha256 "9218e58e99ea425b61fa06f47c25474ea6a5dd91ff53a87d9693efc694454919"
    end
  end

  def install
    bin.install "vantage"
    bin.install "vantage-check"
  end

  test do
    assert_match "vantage-md, version", shell_output("#{bin}/vantage --version")
    assert_match "vantage-check 0.13.0", shell_output("#{bin}/vantage-check --version")
  end
end
