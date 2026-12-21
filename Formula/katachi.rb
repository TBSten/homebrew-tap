# The `katachi` command: the install kit for https://github.com/TBSten/katachi, and the commands
# that go with it. The tarball holds a Kotlin script (`katachi.main.kts`) that pulls the real logic,
# `me.tbsten.katachi:katachi-script`, from Maven Central on first run, so this formula ships no jar
# of its own and only needs a `kotlin` to run the script with.
#
# `url` and `sha256` are rewritten by katachi's publish workflow on every release.
class Katachi < Formula
  desc "Architecture definitions for Kotlin projects: the install kit and CLI of katachi"
  homepage "https://tbsten.github.io/katachi"
  url "https://github.com/TBSten/katachi/releases/download/v0.5.0/katachi-cli-0.5.0.tar.gz"
  sha256 "8e19f572b274dc3e433895c7c0b4eeb9d682e3e6dd817d58cb31133ca8aaea13"
  license "MIT"

  depends_on "kotlin"

  def install
    libexec.install Dir["*"]
    # The 0.4.0 tarball was packed without the execute bit on bin/katachi (KATACHI-455), and the wrapper
    # below execs it, so set it here. Harmless for tarballs that have it.
    chmod 0755, libexec/"bin/katachi"
    # KATACHI_HOME tells bin/katachi where katachi.main.kts was unpacked.
    (bin/"katachi").write_env_script libexec/"bin/katachi", KATACHI_HOME: libexec
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/katachi --version")
  end
end
