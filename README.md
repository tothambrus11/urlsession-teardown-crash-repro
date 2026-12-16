Scratch repro for Linux `URLSession` teardown crashes in swift-corelibs-foundation:
- swiftlang/swift-corelibs-foundation#5469 (OpenSSL atexit race; fixed in 6.4 by #5474)
- swiftlang/swift-corelibs-foundation#5203 / PR #5491 (`_MultiHandle` deallocated with non-zero retain count; libcurl >= 8.11)
- swiftlang/swift-package-manager#8171, #10535
