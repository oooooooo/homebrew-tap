class Csvless < Formula
  desc "Less- and vi-like CSV viewer and editor, with limited Excel support"
  homepage "https://github.com/oooooooo/csvless"
  url "https://github.com/oooooooo/csvless.git",
      using:    :git,
      tag:      "v0.18.25",
      revision: "f4687325b07f1d37afcd6449e6f6a917ef2176ee"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-ldflags", "-X main.version=v#{version}", "-o", bin/"csvless", "./cmd/csvless"
  end

  test do
    assert_match "csvless v#{version}", shell_output("#{bin}/csvless -v")
  end
end
