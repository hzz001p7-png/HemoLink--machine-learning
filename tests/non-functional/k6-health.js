import http from 'k6/http';
import { check, sleep } from 'k6';

const BASE_URL = __ENV.BASE_URL || 'http://localhost:8000';

export const options = {
  vus: 20,
  duration: '2m',
  thresholds: {
    http_req_duration: ['p(95)<2500'],
    http_req_failed: ['rate<0.01'],
  },
};

export default function () {
  const response = http.get(`${BASE_URL}/health`);
  check(response, {
    'status HTTP 200': (r) => r.status === 200,
    'resposta JSON': (r) => (r.headers['Content-Type'] || '').includes('application/json'),
  });
  sleep(1);
}
