import socket
import unittest
from unittest.mock import patch

from network_checker import check_connectivity

class TestNetworkConnectivityChecker(unittest.TestCase):

    @patch("network_checker.socket.create_connection")
    def test_successful_connection(self, mock_connection):
        result = check_connectivity("example.com")

        self.assertTrue(result)
        mock_connection.assert_called_once_with(
            ("example.com", 443),
            timeout=5.0
        )
    @patch("network_checker.socket.create_connection")
    def test_hostname_resolution_failure(self, mock_connection):
        mock_connection.side_effect = socket.gaierror

        result = check_connectivity("invalid.example")

        self.assertFalse(result)

    @patch("network_checker.socket.create_connection")
    def test_connection_timeout(self, mock_connection):
        mock_connection.side_effect = socket.timeout

        result = check_connectivity("slow.example")

        self.assertFalse(result)