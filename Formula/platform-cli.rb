# Homebrew formula for the CLI. A template: .gitea/scripts/publish-cli.sh fills in
# the @…@ fields for each CLI release and commits the result to the tap on the
# package host. Edit this file, never the tap's copy
class PlatformCli < Formula
  desc "Command-line client for the platform"
  homepage "https://beta.backend.com"
  version "0.584.0"

  on_macos do
    # The bundled Erlang runtime is built for macOS 14 and later
    depends_on macos: :sonoma

    on_arm do
      url "https://packages.backend.com/cli/0.584.0/platform-cli-macos-arm64"
      sha256 "ba4962c4e00a0d3df93613ecdfd2f403dbf6300ba60930ad12aa4dd20bea93f1"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.584.0/platform-cli-macos-amd64"
      sha256 "f951e199738d6ae0ffccb1ebf45a4b22e549a74b44733d43271ef1abaa10388e"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.backend.com/cli/0.584.0/platform-cli-linux-arm64"
      sha256 "1fec60772910d9f7b61bc903da579906335e029cc01c8a5d0017d25935d78adc"
    end
    on_intel do
      url "https://packages.backend.com/cli/0.584.0/platform-cli-linux-amd64"
      sha256 "a979d62a15923730d64f3fe01209e27f3871bea3bc2e6e7eb19a177923415e9a"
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
