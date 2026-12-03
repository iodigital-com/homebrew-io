class Lokex < Formula
  desc "Utility tool to export localization strings from Lokalise"
  homepage "https://github.com/iodigital-com/lokex"
  url "https://github.com/iodigital-com/lokex/releases/download/1.0.23789322161/lokex-1.0.23789322161.zip"
  sha256 "71e8572b9d20a75c7c40a022f10072b562d81006ca0fed6a08e39d1ca810769e"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]

    (bin/"lokex").write_env_script libexec/"bin/lokex-cli",
                                   JAVA_HOME: Formula["openjdk"].opt_prefix
  end

  test do
    ENV["LOKALISE_TOKEN"] = "dummy"
    output = shell_output("#{bin}/lokex -c /tmp/nonexistent.json 2>&1", 128)
    assert_match "No such file", output
  end
end
