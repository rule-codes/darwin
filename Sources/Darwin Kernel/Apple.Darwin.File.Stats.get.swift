#if canImport(Darwin)

    public import Apple_Darwin_Kernel
    public import ISO_9945

    extension Apple.Darwin.File.Stats {

        public static func get(
            descriptor: borrowing ISO.`9945`.Kernel.Descriptor
        ) throws(ISO.`9945`.Kernel.File.Stats.Error) -> Self {
            try Apple.Darwin.File.Stats.get(descriptor)
        }
    }

#endif
