from django.test import TestCase

# Create your tests here.

class ApplicationTests(TestCase):

    def test_dashboard(self):
        response = self.client.get('/')
        self.assertEqual(response.status_code, 200)

    def test_health_check(self):
        response = self.client.get('/health/')
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.json(), {
            'status': 'healthy'
        })

    def test_dashboard_content(self):
        response = self.client.get('/')
        self.assertContains(response, 'CloudOps Monitor')