#if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
    extension POSIX.Kernel {

        @available(*, deprecated, renamed: "Darwin.Kernel.Event.Queue")
        public typealias Kqueue = Darwin.Kernel.Event.Queue
    }
#endif
