from unittest import mock

from django.db import DatabaseError
from django.test import TestCase
from django.urls import reverse


class HealthCheckTests(TestCase):
    def test_returns_ok_when_database_is_reachable(self):
        response = self.client.get(reverse("health"))

        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json(), {"status": "ok", "database": "ok"})

    def test_returns_503_when_database_fails(self):
        with mock.patch("core.views.connection.cursor", side_effect=DatabaseError):
            with self.assertLogs("core.views", level="ERROR"):
                response = self.client.get(reverse("health"))

        self.assertEqual(response.status_code, 503)
        self.assertEqual(response.json()["status"], "error")

    def test_rejects_non_get_methods(self):
        response = self.client.post(reverse("health"))

        self.assertEqual(response.status_code, 405)
