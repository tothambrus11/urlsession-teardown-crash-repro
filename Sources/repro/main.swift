import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
let args = CommandLine.arguments
let mode = args.count > 1 ? args[1] : "exit"
let url = URL(string: "https://www.swift.org/index.html")!
switch mode {
case "exit":
  // #5469 shape: session dies racing process exit (atexit OpenSSL cleanup).
  let session = URLSession(configuration: .default)
  _ = try await session.data(from: url)
  session.finishTasksAndInvalidate()
case "drop":
  // #5203/#5491 shape: short-lived sessions deallocated mid-process.
  for i in 1...5 {
    do {
      let s = URLSession(configuration: .default)
      _ = try await s.data(from: url)
    }
    try await Task.sleep(nanoseconds: 300_000_000)
    print("iteration \(i) ok")
  }
default: break
}
