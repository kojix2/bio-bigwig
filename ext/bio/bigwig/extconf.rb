require "mkmf"

abort "libcurl headers and library are required" unless have_header("curl/curl.h") &&
                                                        have_library("curl", "curl_easy_init", "curl/curl.h")
abort "zlib headers and library are required" unless have_header("zlib.h") &&
                                                     have_library("z", "uncompress", "zlib.h")

$VPATH << "$(srcdir)/libBigWig"
$srcs = ["bigwigext.c", *Dir.glob("libBigWig/*.c", base: __dir__)]

create_makefile("bio/bigwig/bigwigext")
