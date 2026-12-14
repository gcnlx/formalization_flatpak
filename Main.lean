structure Runtime where
  name: String
  libraries: List String

structure Application where
  name: String
  runtime: Runtime
  sockets: List Socket

structure BundleLibrary where
  name: String
  application: Application
