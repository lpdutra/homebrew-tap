class Garimpo < Formula
  desc "Fast, light file search and replace"
  homepage "https://github.com/lpdutra/Garimpo_Search_Tool"
  url "https://github.com/lpdutra/Garimpo_Search_Tool/archive/refs/tags/v2.3.1.tar.gz"
  sha256 "56be3ee699e36e7e226dc809082bdfffa65a4138fa7f98acbc016328b2dce83f"
  head "https://github.com/lpdutra/Garimpo_Search_Tool.git", branch: "main"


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
