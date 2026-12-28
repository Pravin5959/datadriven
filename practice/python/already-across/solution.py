def transfer_files(event_keys: list[str], source: dict[str, str], dest: dict[str, str]) -> list[str]:
  to_transfer: dict[str, None] = {}

  for key in event_keys:
    if key in source and source[key] != dest.get(key):
      to_transfer[key] = None

  return list(to_transfer.keys())
