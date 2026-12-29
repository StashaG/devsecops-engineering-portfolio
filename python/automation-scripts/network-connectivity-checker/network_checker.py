import socket


def check_connectivity(hostname: str) -> bool:
    """Check whether a connection can be established."""

    port = 443
    timeout = 5.0

    try:
        with socket.create_connection(
            (hostname, port),
            timeout=timeout
        ):
            return True
        
    except socket.timeout:
        print("Connection timed out.")
        return False

    except socket.gaierror:
        print("Unable to resolve hostname.")
        return False

    except OSError as error:
        print(f"Connection error: {error}")
        return False

def main() -> None:
    hostname = input("Enter a website or hostname: ").strip()

    if not hostname:
        print("Please enter a valid hostname.")
        return

    print(f"\nChecking connectivity to {hostname}...")

    if check_connectivity(hostname):
        print(f"SUCCESS: {hostname} is reachable!")
    else:
        print(f"FAILED: Unable to reach {hostname}.")

    
if __name__ == "__main__":
    main()     