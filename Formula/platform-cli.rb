# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.591.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.591.0/platform-cli-macos-arm64"
      sha256 "ad952b29f2ecac48d428ef80e8813438df85f995197a695cc2440dd68bf227ee"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.591.0/platform-cli-macos-amd64"
      sha256 "ea489e3489ca50ce0d6c40955fb4cfb9242df9328d52491a3cdb5b31aa0f19f7"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.591.0/platform-cli-linux-arm64"
      sha256 "e787d2b81cbe15965f4a83a8063625d3ff07bf43ecbdd6112b00643b56c51f6c"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.591.0/platform-cli-linux-amd64"
      sha256 "a3c588e1a3707ba9211e86996d44fac07742767da5171b523912ea06aa12ac7d"
    end
  end

  def install
    # The download is the bare binary, named for its platform, and HTTP carries
    # no file mode, so it arrives not executable
    binary = Dir["platform-cli-*"].first
    chmod 0755, binary
    bin.install binary => "platform"
    generate_completions_from_executable(bin/"platform", "completions")
  end

  test do
    assert_equal "platform #{version}", shell_output("#{bin}/platform version").strip
  end
end
