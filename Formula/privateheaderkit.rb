class Privateheaderkit < Formula
  desc "Generate searchable private headers and symbol lists for Apple platforms"
  homepage "https://github.com/lynns-lab/PrivateHeaderKit"
  url "https://github.com/lynns-lab/PrivateHeaderKit/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "db4101f14c3882e6b3f154e244502fb461a37d951947b9c4eda0e99632681577"
  license "MIT"

  bottle do
    root_url "https://github.com/lynns-lab/homebrew-tap/releases/download/privateheaderkit-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f9ac9e30a8dedbfc7375e3ba0bc2f5c7ecb00e7132239898ec58f5254c93b59f"
  end

  depends_on xcode: ["27.0", :build]
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    # Swift Build runs Clang without the Ruby environment required by Homebrew’s compiler shim.
    ENV.delete "CC"
    system "scripts/build-release.sh", "--version", "v#{version}",
           "--output-dir", buildpath/"products"
    libexec.install Dir["products/*"]
    bin.install_symlink libexec/"privateheaderkit"
  end

  test do
    (testpath/"Fixture.m").write <<~OBJC
      #import <Foundation/Foundation.h>
      @interface PHKFormulaFixture : NSObject
      @property(nonatomic) NSInteger value;
      @end
      @implementation PHKFormulaFixture
      @end
      int PHKFormulaSymbol(void) { return 42; }
    OBJC
    system ENV.cc, "-dynamiclib", "-fobjc-arc", "-framework", "Foundation",
           "Fixture.m", "-o", "libFixture.dylib"
    system libexec/"privateheaderkit-raw-helper", "-o", testpath/"headers", testpath/"libFixture.dylib"
    assert_match "@interface PHKFormulaFixture", (testpath/"headers/PHKFormulaFixture.h").read
    assert_match "PHKFormulaSymbol",
                 shell_output("#{bin}/privateheaderkit search PHKFormulaSymbol --in #{testpath}/headers")
  end
end
