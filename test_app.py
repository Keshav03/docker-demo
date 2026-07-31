from app import app


def client():
    app.testing = True
    return app.test_client()


def test_hello_route_returns_200():
    resp = client().get("/")
    assert resp.status_code == 200
    assert b"Hello from inside a Docker container!" in resp.data


def test_health_route_returns_ok_status():
    resp = client().get("/health")
    assert resp.status_code == 200
    assert resp.get_json() == {"status": "ok"}


def test_unknown_route_returns_404():
    resp = client().get("/nope")
    assert resp.status_code == 404
