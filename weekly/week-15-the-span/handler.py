import json
from datetime import datetime, timezone


class Handler:

  def process(self, raw):

    try:
      record = json.loads(raw)
      if not isinstance(record, dict):
        return []

      kinds = {1: "INTERNAL", 2: "SERVER", 3: "CLIENT", 4: "PRODUCER"}

      required = [
        "span_id",
        "trace_id",
        "service",
        "kind",
        "start_time",
        "end_time",
        "status_code",
      ]

      if not all(key in record for key in required):
        return []

      kind = int(record["kind"])
      if kind not in kinds:
        return []

      start_time = int(record["start_time"])
      end_time = int(record["end_time"])

      if end_time < start_time:
        return []
      started_at = datetime.fromtimestamp(start_time / 1e9, tz=timezone.utc)

      duration_ms = (end_time - start_time) / 1_000_000

      return [
        {
          "span_id": record["span_id"],
          "trace_id": record["trace_id"],
          "service": record["service"],
          "kind": kinds[kind],
          "started_at": started_at,
          "duration_ms": duration_ms,
          "error": record["status_code"] == 2,
        }
      ]

    except (
      json.JSONDecodeError,
      KeyError,
      TypeError,
      ValueError,
      OverflowError,
      OSError,
    ):
      # Skip malformed records instead of terminating the stream
      return []

  def finalize(self):
    return []
