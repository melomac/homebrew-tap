class Asbs < Formula
  desc "Look up domains or URLs with the Safe Browsing service of macOS"
  homepage "https://codeberg.org/melomac/safebrowsing"
  url "https://codeberg.org/melomac/safebrowsing/releases/download/v1.2.1/asbs.zip"
  sha256 "e85290fda9fb1f8ba095b5cac4a1777891a329efa981d696d8dbd5fb2519eca8"
  license "GPL-3.0-or-later"

  livecheck do
    url "https://codeberg.org/melomac/safebrowsing/releases.atom"
    strategy :page_match
    regex(%r{/tag/v?([\d.]+)["'<\s]}i)
  end

  head do
    url "https://codeberg.org/melomac/safebrowsing.git", branch: "main"
    depends_on xcode: ["26.0", :build]
  end

  depends_on :macos

  def install
    if build.head?
      system "swift", "build", "--disable-sandbox", "-c", "release"
      bin.install ".build/release/asbs"
    else
      bin.install "asbs"
    end
    prefix.install "LICENSE"
    generate_completions_from_executable(bin/"asbs", "--generate-completion-script")
  end

  test do
    assert_equal "testsafebrowsing.appspot.com/s/malware.html\n", shell_output("#{bin}/asbs https://testsafebrowsing.appspot.com/s/malware.html --local --quiet --unsafe")
    assert_match "Invalid domain name or URL: not a URL", shell_output("#{bin}/asbs 'not a URL' 2>&1")
  end
end
