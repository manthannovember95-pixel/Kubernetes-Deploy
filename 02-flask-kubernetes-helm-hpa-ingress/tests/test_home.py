from app import create_app

def test_home():
    app=create_app()
    c=app.test_client()
    r=c.get("/")
    assert r.status_code==200
    assert "message" in r.get_json()
