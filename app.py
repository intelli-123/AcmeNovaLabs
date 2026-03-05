from flask import Flask, render_template, request, redirect, url_for, flash
import os

def create_app():
    app = Flask(__name__, static_url_path="/static", static_folder="static", template_folder="templates")
    app.secret_key = os.environ.get("SECRET_KEY", "dev-secret-key")  # replace in production

    @app.context_processor
    def inject_company():
        return {"COMPANY_NAME": "AcmeNova Labs"}

    @app.route("/")
    def home():
        return render_template("index.html", title="Home")

    @app.route("/about")
    def about():
        return render_template("about.html", title="About")

    @app.route("/services")
    def services():
        services_list = [
            {"name": "Cloud Modernization", "desc": "Migrate and optimize workloads on AWS/Azure/GCP."},
            {"name": "Data Engineering", "desc": "Build reliable pipelines and lakehouse architectures."},
            {"name": "Applied AI", "desc": "LLM apps, copilots, and MLOps for real business outcomes."},
        ]
        return render_template("services.html", title="Services", services=services_list)

    @app.route("/contact", methods=["GET", "POST"])
    def contact():
        if request.method == "POST":
            name = request.form.get("name", "").strip()
            email = request.form.get("email", "").strip()
            message = request.form.get("message", "").strip()

            if not name or not email or not message:
                flash("Please fill in all fields.", "error")
                return redirect(url_for("contact"))

            # In real app: store in DB or send email.
            print(f"[CONTACT] Name: {name} | Email: {email} | Message: {message}")
            flash("Thanks! We’ll get back to you soon.", "success")
            return redirect(url_for("contact"))

        return render_template("contact.html", title="Contact")

    return app

if __name__ == "__main__":
    app = create_app()
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port, debug=True)