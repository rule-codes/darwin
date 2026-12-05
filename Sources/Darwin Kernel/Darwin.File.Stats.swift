#if canImport(Darwin)

    public import Apple_Darwin_Kernel
    public import ISO_9945

    extension Darwin.File.Stats {

        public static func get(
            descriptor: borrowing ISO.`9945`.Kernel.Descriptor
        ) throws(Error) -> Self {
            try Apple_Darwin_Kernel::Darwin.File.Stats.get(descriptor)
        }
    }

#endif
