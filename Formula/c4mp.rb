# Homebrew formula for c4mp (tap tgsoon2002/homebrew-c4mp, file Formula/c4mp.rb). Formerly c4pm (formula_renames.json).
# Installs the prebuilt single-file executables from github.com/tgsoon2002/c4mp-releases (no linux-arm64 build).
class C4mp < Formula
  desc "Zoomable C4 architecture map you and your AI agents share: plan, code and board"
  homepage "https://github.com/tgsoon2002/c4mp"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-arm64"
      sha256 "0128f2e8a865b9d75354c125e0209960c5928aaf59d690fca1a8369594d446ef"
    end
    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-darwin-x64"
      sha256 "18e86010b4226113fa56709aa99852295c15132991632720cc1a78e73b9b662b"
    end
  end

  on_linux do
    depends_on arch: :x86_64 # no linux-arm64 build yet

    on_intel do
      url "https://github.com/tgsoon2002/c4mp-releases/releases/download/v#{version}/c4mp-#{version}-linux-x64"
      sha256 "20a08e576def6dfdead9ebd9035ce1ab3ec5d826d5c7dd39de2a6c725c7b4892"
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
