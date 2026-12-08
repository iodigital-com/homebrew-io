class Figex < Formula
  desc "Utility tool to export styles and icons from Figma using the Figma REST API"
  homepage "https://github.com/iodigital-com/figex"
  url "https://github.com/iodigital-com/figex/releases/download/1.0.48018739565/figex-1.0.48018739565.zip"
  sha256 "1c26066c118685aaedc74be690dab28ee29a06c8a16b5a358c76e53a345eace1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]

    (bin/"figex").write_env_script libexec/"bin/figex-cli",
                                   JAVA_HOME: formula_opt_prefix("openjdk")
  end

  test do
    ENV["FIGMA_TOKEN"] = "dummy"
    output = shell_output("#{bin}/figex -c /tmp/nonexistent.json 2>&1", 128)
    assert_match "Config file does not exist", output
  end
end
