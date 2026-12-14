public enum VRockNavigationBuildConfiguration {
    public static var requiresActivation: Bool {
        #if DEBUG
        false
        #else
        true
        #endif
    }
}
