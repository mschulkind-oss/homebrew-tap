class YoloJail < Formula
  desc "Declarative agentic development environments, from a sealed jail to your host"
  homepage "https://github.com/mschulkind-oss/yolo-jail"
  url "https://github.com/mschulkind-oss/yolo-jail/archive/refs/tags/v0.22.0.tar.gz"
  sha256 "cf280bc1bb1f6bb8d3a99ac3c301acce3fdce096d97a7da51645a7d1b597b6e6"
  license "Apache-2.0"

  depends_on "go" => :build

  on_macos do
    on_arm do
      on_sonoma :or_newer do
        depends_on "terminal-notifier"
      end
    end
  end

  def install
    ldflags = %W[
      -s -w
      -X github.com/mschulkind-oss/yolo-jail/internal/version.buildVersion=#{version}+g21e26344869f
      -X github.com/mschulkind-oss/yolo-jail/internal/version.GitCommit=21e26344869f
    ]
    system "go", "build", *std_go_args(output: bin/"yolo", ldflags: ldflags.join(" ")), "./cmd/yolo"

    # Stage the prebuilt source bundle beside the binary for checkout-less installs.
    with_env("VERSION" => "#{version}+g21e26344869f", "COMMIT" => "21e26344869f") do
      system "scripts/stage-source-bundle.sh", pkgshare.to_s
    end
  end

  def caveats
    <<~EOS
      The first `yolo` run in a workspace builds or pulls the jail's
      container image (nix), which takes a while; later runs reuse it.
    EOS
  end

  test do
    assert_equal "yolo-jail #{version}+g21e26344869f", shell_output("#{bin}/yolo --version").strip
  end
end
