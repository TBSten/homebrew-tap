# The `katachi` command: the install kit for https://github.com/TBSten/katachi, and the commands
# that go with it. The tarball holds a Kotlin script (`katachi.main.kts`) that pulls the real logic,
# `me.tbsten.katachi:katachi-script`, from Maven Central on first run, so this formula ships no jar
# of its own and only needs a `kotlin` to run the script with.
#
# `url` and `sha256` are rewritten by katachi's publish workflow on every release.
class Katachi < Formula
  desc "Architecture definitions for Kotlin projects: the install kit and CLI of katachi"
  homepage "https://tbsten.github.io/katachi"
  url "https://github.com/TBSten/katachi/releases/download/v0.4.0/katachi-cli-0.4.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on "kotlin"

  def install
    libexec.install Dir["*"]
    # KATACHI_HOME tells the script where katachi-install.sh and the rest of the kit were unpacked.
    (bin/"katachi").write_env_script libexec/"bin/katachi", KATACHI_HOME: libexec
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/katachi --version")
  end
end
