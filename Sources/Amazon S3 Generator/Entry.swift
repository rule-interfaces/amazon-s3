#if Generator
    import Amazon_Smithy_Command
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

extension Entry {
    #if Generator
        static func main() async throws(Amazon.Smithy.Command.Error) {
            if CommandLine.arguments.contains("generate") {
                var smithy = Amazon.Smithy.Command()
                try await smithy.run()
            }
            await OpenAPI.Generator.Command.main()
        }
    #else
        static func main() {
            print("Run with --traits Generator.")
        }
    #endif
}
