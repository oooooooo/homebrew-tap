class Csvless < Formula
  desc "Less- and vi-like CSV viewer and editor, with limited Excel support"
  homepage "https://github.com/oooooooo/csvless"
  url "https://github.com/oooooooo/csvless.git",
      using:    :git,
      tag:      "v0.18.12",
      revision: "56a8fb3340708a214f759180b52fda2fee575d05"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-ldflags", "-X main.version=v#{version}", "-o", bin/"csvless", "./cmd/csvless"
  end

  test do
    assert_match "csvless v#{version}", shell_output("#{bin}/csvless -v")
  end
end
