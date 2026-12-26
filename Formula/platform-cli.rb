# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.581.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.beta.backend.com/cli/0.581.0/platform-cli-macos-arm64"
      sha256 "7ba3322c7236a410f15801abc9843482735837a40d92c0fda4221d96473fb801"
    end
    on_intel do
      url "https://packages.beta.backend.com/cli/0.581.0/platform-cli-macos-amd64"
      sha256 "a299449427d34b76ea1edb6b2ef176d7814550c01c932ffe29a54630e2c323f4"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.beta.backend.com/cli/0.581.0/platform-cli-linux-arm64"
      sha256 "1bc81877370faf4345a3c2f9ed95b9c83c455e10f8bd13802a491cb92df9ea59"
    end
    on_intel do
      url "https://packages.beta.backend.com/cli/0.581.0/platform-cli-linux-amd64"
      sha256 "8468854998fd2963ebd5da95998314a8f6523631815380e658919af24b11fa27"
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
