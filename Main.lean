structure Runtime where
  name: String
  libraries: List String

-- namespace Filesystem

-- Implemented as available under https://github.com/flatpak/flatpak/blob/main/common/flatpak-context.c
inductive Socket where
  | x11
  | wayland
  | pulseaudio
  | session_bus
  | system_bus
  | fallback_x11
  | ssh_auth
  | pcsc
  | cups
  | gpg_agent
  | inherit_wayland_socket

-- Keyword that grant broad access to the host
inductive FilesytemKeywords where
  | home
  | host
  | hostEtc
-- TODO: There is more filesystem keyword to be implemented.
-- filesystems (list) under https://docs.flatpak.org/en/latest/flatpak-command-reference.html

-- Access mode for the Filesytem
inductive AccessMode where
  | readOnly
  | readWrite
  | createIfMissing

structure FilesystemPermission where
  keyword: FilesystemKeyword
  mode: AccessMode

-- end Filesystem

structure Application where
  name: String
  runtime: Runtime
  sockets: List Socket

structure BundleLibrary where
  name: String
  application: Application
