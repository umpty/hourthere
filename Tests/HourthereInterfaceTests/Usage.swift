import Darwin

/// What this process uses.
enum Usage {
  private static var info: rusage_info_v4 {
    var info = rusage_info_v4()
    // SAFETY: the call fills a structure of this version, which lives until it returns.
    withUnsafeMutablePointer(to: &info) {
      unsafe $0.withMemoryRebound(to: rusage_info_t?.self, capacity: 1) {
        _ = unsafe proc_pid_rusage(getpid(), RUSAGE_INFO_V4, $0)
      }
    }
    return info
  }

  static var bytes: UInt64 { info.ri_phys_footprint }

  static var seconds: Int {
    var base = mach_timebase_info()
    // SAFETY: the call fills the structure and keeps nothing.
    unsafe mach_timebase_info(&base)
    let ticks = Double(info.ri_user_time + info.ri_system_time)
    return Int(ticks * Double(base.numer) / Double(base.denom) / 1e9)
  }
}
