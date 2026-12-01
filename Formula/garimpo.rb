class Garimpo < Formula
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"
  url "https://github.com/lpdutra/Garimpo_Search_Tool/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "78be79b9b290fb039f5adca75170dafdd2a2490aa6903e7a870427dfd8f4c0ef"
  head "https://github.com/lpdutra/Garimpo_Search_Tool.git", branch: "main"

  bottle do
    root_url "https://github.com/lpdutra/homebrew-tap/releases/download/garimpo-2.3.0"
    rebuild 2
    sha256 cellar: :any, arm64_tahoe:   "dbae8a2b48cfc93085e291eb9522c6d896d59d09e3fe47c3cf80dcae940e70e2"
    sha256 cellar: :any, arm64_sequoia: "1d773898fe0d2e917e1a07f1da0578e90291524b51057d293ea2406eee96b180"
    sha256 cellar: :any, arm64_linux:   "78e4638a6b70b0ea6bde2fde25f8bbfe8863d8a0670fcdc8a44d82ad3501b111"
    sha256 cellar: :any, x86_64_linux:  "1bf904df82cda32ac852781cb17b7116c68a64a3ce49a1fe0286b4b563790ee8"
  end

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on "qtbase"

  uses_from_macos "zlib"

  def install
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja",
           "-DGARIMPO_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  def caveats
    text = "Install poppler to search inside PDF files:\n  brew install poppler\n"
    if OS.mac?
      text += <<~EOS

        Garimpo.app was installed to:
          #{opt_prefix}/Garimpo.app
        To show it in Applications:
          ln -sf #{opt_prefix}/Garimpo.app /Applications/Garimpo.app
      EOS
    end
    text
  end

  test do
    (testpath/"notes.txt").write "hello garimpo\n"
    assert_match "notes.txt:1:7: hello garimpo", shell_output("#{bin}/garimpo search #{testpath} -p garimpo")
  end
end
