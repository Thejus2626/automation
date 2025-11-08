from flask import Flask, jsonify, request

app = Flask(__name__)
tasks = []

@app.route('/')
def home():
    return "<h1>Flask To-Do API automated using Terraform + Ansible!</h1>"

@app.route('/tasks', methods=['GET', 'POST'])
def manage_tasks():
    if request.method == 'POST':
        data = request.json
        tasks.append(data)
        return jsonify({"message": "Task added!", "tasks": tasks}), 201
    return jsonify(tasks)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5002)