#if Generator
    import Amazon_Smithy_Command
#endif

@main enum Entry {
}

extension Entry {
    #if Generator
        static func main() async throws(Amazon.Smithy.Command.Error) {
            try await Amazon.Smithy.Command.generator()
        }
    #else
        static func main() {
            print("Run with --traits Generator.")
        }
    #endif
}
