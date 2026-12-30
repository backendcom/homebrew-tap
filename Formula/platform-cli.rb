# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.590.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.590.0/platform-cli-macos-arm64"
      sha256 "9f51cb19c2d5df0dd103362a8c7dd254ad8fb11adf0d716a7b69d95762e8e0eb"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.590.0/platform-cli-macos-amd64"
      sha256 "abe709221fac6416e42f9edfa8d2c36567ec1eb2f2778646fa4247623614c0a4"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.590.0/platform-cli-linux-arm64"
      sha256 "fbe2bf9fd121b6d2e0ce336c80235ec4559a322f26f40af2cce87110ffb51fd5"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.590.0/platform-cli-linux-amd64"
      sha256 "ba5db7a597db25c7e19ee6592aafacc5d7e75c5c87818a0f18d4fa6204f54d0b"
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
