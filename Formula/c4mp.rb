# Homebrew formula for c4mp (tap tgsoon2002/homebrew-c4mp, file Formula/c4mp.rb). Formerly c4pm (formula_renames.json).
# Installs the prebuilt single-file executables from github.com/tgsoon2002/c4mp-releases (no linux-arm64 build).
class C4mp < Formula
  desc "Zoomable C4 architecture map you and your AI agents share: plan, code and board"
  homepage "https://github.com/tgsoon2002/c4mp"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-arm64"
      sha256 "c86ea140d729f56a4dd84acebd2f2956b5b42fc3a740249187bf49f1edec0f67"
    end
    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-x64"
      sha256 "0d5713c61b0adc97208be4945619aec08797ad43d2d3896fd12927994781f1f9"
    end
  end

  on_linux do
    depends_on arch: :x86_64 # no linux-arm64 build yet

    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-linux-x64"
      sha256 "55f9728735b9b5fd79eb95185e4e8b242fae90786b6cb62e8b9503b52d215bcb"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    # The download is the bare executable; bin.install renames it and sets it executable.
    bin.install "c4mp-#{version}-#{os}-#{arch}" => "c4mp"
    # The old command name keeps working for two versions (it prints a one-line note).
    bin.install_symlink "c4mp" => "c4pm"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/c4mp --version").strip
  end
end
