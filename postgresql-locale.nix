{ config, lib, ... }:

# Use the builtin locale provider for PostgreSQL,
# otherwise *every single glibc upgrade* (e.g. on new NixOS releases)
# will result in "collation version mismatch" warnings,
# which is incredibly annoying and useless for all my SQL needs.
{
  services.postgresql.initdbArgs = lib.mkIf config.services.postgresql.enable [
    # Sort order comes from PostgreSQL, not glibc.
    "--locale-provider=builtin"
    # Full case mapping: upper('Straße') = 'STRASSE'
    "--builtin-locale=PG_UNICODE_FAST"
    # Character classes for full text search.
    # (With plain --locale=C, umlauts do not count as letters.)
    "--locale=C.UTF-8"
  ];
}
