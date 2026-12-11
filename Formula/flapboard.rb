class Flapboard < Formula
  desc "Lightweight, local-first, cross-agent ticketing and feedback hub"
  homepage "https://github.com/mschulkind-oss/flapboard"
  url "https://github.com/mschulkind-oss/flapboard/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac23d6308a9f378dc0c8ca2b14949cb4dc78579a0edd28a871321bb881b5fbde"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/mschulkind-oss/flapboard/internal/cli.Version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/flapboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flapboard version")
  end
end
