class Hijackey < Formula
  desc "Hijack keystrokes for CLIs that won't let you rebind them"
  homepage "https://github.com/oooooooo/hijackey"
  url "https://github.com/oooooooo/hijackey.git",
      using:    :git,
      tag:      "v0.1.5",
      revision: "7fe7b18444d4e99a2f6ba685e63f22bc7bcc756f"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-ldflags", "-X main.version=v#{version}", "-o", bin/"hijackey", "."
  end

  test do
    output = shell_output("#{bin}/hijackey 2>&1", 1)
    assert_match "usage:", output
  end
end
