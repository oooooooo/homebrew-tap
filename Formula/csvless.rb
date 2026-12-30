class Csvless < Formula
  desc "Less- and vi-like CSV viewer and editor, with limited Excel support"
  homepage "https://github.com/oooooooo/csvless"
  url "https://github.com/oooooooo/csvless.git",
      using:    :git,
      tag:      "v0.18.34",
      revision: "2e2d63f0bd4e367589a1c1aa0153d82bc0c84812"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-ldflags", "-X main.version=v#{version}", "-o", bin/"csvless", "./cmd/csvless"
  end

  test do
    assert_match "csvless v#{version}", shell_output("#{bin}/csvless -v")
  end
end
