class Unrar < Formula
  desc "Unarchiver for .rar files"
  homepage "https://www.rarlab.com/rar_add.htm"
  url "https://www.rarlab.com/rar/unrarsrc-7.3.3.tar.gz"
  sha256 "d4221a218c58be33154e0aba4249b6f5eb022e9f72fa7ba3d61906f63be8c970"
  license "UnRAR"

  bottle do
    root_url "https://ghcr.io/v2/ericzhang456/tap"
    manifest_sha256 "2d9a06df16add6baf93ddaa29ef29d822f92504fffef906582eb6ccdd3969e10"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3977128a96863bd8b34134cbe2113164200b84911746a47c89380d0f5fabd596"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "82b5f0f669f8c7592cfe8d97a7f36a765aded0fd53259ddc9a4a5213a7a6cdb8"
    sha256 cellar: :any,                 x86_64_linux:      "d894b812fb3f1599e29db65782d8f6b6236580382b000018e689794aeb45b975"
  end

  depends_on "coreutils" => :build
  conflicts_with cask: "rar", because: "rar also ships with unrar"

  patch :DATA

  deny_network_access!

  def install
    ENV.deparallelize
    system "make", "STRIP=true", "DESTDIR=#{prefix}"
    system "make", "STRIP=true", "DESTDIR=#{prefix}", "install"
  end

  test do
    system bin/"unrar"
  end
end

__END__
diff --git a/makefile b/makefile
index f7fe61a..d8e07e6 100644
--- a/makefile
+++ b/makefile
@@ -66,14 +66,14 @@ lib:	$(OBJECTS) $(LIB_OBJ)
 	$(AR) rcs libunrar.a $(OBJECTS) $(LIB_OBJ)
 
 install-unrar:
-			install -D unrar $(DESTDIR)/bin/unrar
+			ginstall -D unrar $(DESTDIR)/bin/unrar
 
 uninstall-unrar:
 			rm -f $(DESTDIR)/bin/unrar
 
 install-lib:
-		install libunrar.so $(DESTDIR)/lib
-		install libunrar.a $(DESTDIR)/lib
+		ginstall libunrar.so $(DESTDIR)/lib
+		ginstall libunrar.a $(DESTDIR)/lib
 
 uninstall-lib:
 		rm -f $(DESTDIR)/lib/libunrar.so
