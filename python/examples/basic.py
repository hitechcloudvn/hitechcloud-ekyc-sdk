"""Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET."""

from hitechcloud_ekyc import ApiError, Ekyc


def main() -> None:
    client = Ekyc()
    try:
        print(client.usage.get_usage())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
