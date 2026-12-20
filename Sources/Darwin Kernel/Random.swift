#if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)

    extension Random {

        public static func fill(
            _ bytes: inout MutableRawSpan
        ) throws(Error) {
            try bytes.withUnsafeMutableBytes { (buffer: UnsafeMutableRawBufferPointer) throws(Error) in
                try unsafe Apple.Darwin.Kernel.Random.arc4random(buffer)
            }
        }
    }

#endif
