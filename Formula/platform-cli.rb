# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.585.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.585.0/platform-cli-macos-arm64"
      sha256 "880f4f6bc93f61ee888e8ba189c3e4cc34c7a1a535082ad84849d872fcd682d7"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.585.0/platform-cli-macos-amd64"
      sha256 "37d15ffd2d9880ba8dc29023506cc51ef70b90756309f06bbd7e689ad47cde48"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.585.0/platform-cli-linux-arm64"
      sha256 "e1b6597bee8a611187f41ea36095c027558d7b71feeceba2c49ceb0fadb6f519"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.585.0/platform-cli-linux-amd64"
      sha256 "08e56da03945682630507028b208195fcc96f77b1a369a1a3eb7530ba6282c09"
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
