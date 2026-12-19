from flask import Flask, jsonify
from azure.identity import DefaultAzureCredential
from azure.storage.blob import BlobServiceClient

ACCOUNT_NAME = "acdenied234567"

app = Flask(__name__)
client = BlobServiceClient(
    account_url=f"https://{ACCOUNT_NAME}.blob.core.windows.net",
    credential=DefaultAzureCredential(),
)


@app.route("/")
def home():
    return "AccessDenied lab app"


@app.route("/files")
def files():
    container = client.get_container_client("docs")
    names = [b.name for b in container.list_blobs()]
    return jsonify(files=names)


@app.route("/crash")
def crash():
    return str(1 / 0)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000, debug=False)