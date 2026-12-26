class Unrar < Formula
  desc "Unarchiver for .rar files"
  homepage "https://www.rarlab.com/rar_add.htm"
  url "https://www.rarlab.com/rar/unrarsrc-7.3.3.tar.gz"
  sha256 "d4221a218c58be33154e0aba4249b6f5eb022e9f72fa7ba3d61906f63be8c970"
  license "UnRAR"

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
