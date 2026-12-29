class Cephalon < Formula
  desc "Records coding agent sessions for your Cephalon server"
  homepage "https://cephalon.dev"
  url "https://github.com/cephalonhq/cephalon-releases/releases/download/cli-v0.1.0/cephalon-darwin-arm64"
  version "0.1.0"
  sha256 "6d8881bc429946d9cb6cfb9ea24bcc3eeb0d3b5090f691290e7693e671289df3"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "cephalon-darwin-arm64" => "cephalon"
  end

  def caveats
    <<~EOS
      Next:
        cephalon login <address>
        cephalon setup
      After an upgrade, run cephalon setup again.
    EOS
  end

  test do
    assert_equal "cephalon #{version}", shell_output("#{bin}/cephalon version").strip
  end
end
