class Garimpo < Formula
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"
  url "https://github.com/lpdutra/Garimpo_Search_Tool/archive/refs/tags/v2.3.1.tar.gz"
  sha256 "56be3ee699e36e7e226dc809082bdfffa65a4138fa7f98acbc016328b2dce83f"
  head "https://github.com/lpdutra/Garimpo_Search_Tool.git", branch: "main"

  bottle do
    root_url "https://github.com/lpdutra/homebrew-tap/releases/download/garimpo-2.3.1"
    rebuild 1
    sha256 cellar: :any, arm64_tahoe:   "a9650c517939066b7b733424110953fb431f8b2385660d97e31f00453d3551f7"
    sha256 cellar: :any, arm64_sequoia: "ffc51927f6384aa75067288a9ac799217855c909a565f1a0d1e12fb13ae810c2"
    sha256 cellar: :any, arm64_linux:   "c2e78c7e0094ef422b398fd6cfbfd44a033ed4d23d69fffba7b2512afc478d58"
    sha256 cellar: :any, x86_64_linux:  "13b259c95af24a2dba744453a08b3802ab7e977415202841fd64f86344fe0419"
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
