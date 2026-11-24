# The flow CLI, for `brew install thinkmorestupidless/tap/ankka-flow`.
#
# Canonical here, with the version and checksums as placeholders. The release workflow's `homebrew`
# job writes the tag's version into each url (0.0.0 nowhere else: Homebrew reads the version from
# the url, and `brew audit --strict` refuses a `version` line that repeats it) and the checksum
# published beside each native build on the tag's GitHub release — the zero line for each platform
# is found by the comment on it — and commits the result as Formula/ankka-flow.rb in
# thinkmorestupidless/homebrew-tap, beside ankka's own formula. Changes go here; the tap is written
# only by that job.
class AnkkaFlow < Formula
  desc "Command-line client for ankka-flow, streaming pipelines beside ankka"
  homepage "https://flow.ankka.cloud/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thinkmorestupidless/ankka-flow/releases/download/v0.6.0/ankka-flow-cli-0.6.0-macos-arm64.tar.gz"
      sha256 "4928a1958af8041ca8efdf2443d45bf8da8831003bebb574dbb162a861f5a601" # macos-arm64
    end
    on_intel do
      url "https://github.com/thinkmorestupidless/ankka-flow/releases/download/v0.6.0/ankka-flow-cli-0.6.0-macos-x64.tar.gz"
      sha256 "9b29d67741e574c17127e6772dc37099c713f6a4c18d6d0a27e4edeb803e8c1e" # macos-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thinkmorestupidless/ankka-flow/releases/download/v0.6.0/ankka-flow-cli-0.6.0-linux-arm64.tar.gz"
      sha256 "7e13d1cbfb12ba9e92d273d5d6d4e245fdd551cfa6613fd6c33f80ceb8e00311" # linux-arm64
    end
    on_intel do
      url "https://github.com/thinkmorestupidless/ankka-flow/releases/download/v0.6.0/ankka-flow-cli-0.6.0-linux-x64.tar.gz"
      sha256 "32f15810ec5f61ef5a82bbd09081f108c6eda4c6310720a6d4d9b460d685f07a" # linux-x64
    end
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "flow #{version}, protocol", shell_output("#{bin}/flow version")
  end
end
