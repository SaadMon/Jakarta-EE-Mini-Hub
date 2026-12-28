# ⚡ Jakarta EE JSP Mini-Hub

[![Java](https://img.shields.io/badge/Java-Jakarta%20EE%20%7C%20JSP-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://jakarta.ee/)
[![Server](https://img.shields.io/badge/Runtime-Apache%20Tomcat%20%7C%20WildFly-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)](https://tomcat.apache.org/)
[![UI](https://img.shields.io/badge/UI-Responsive%20Dark%20Cards-0EA5E9?style=for-the-badge&logo=css3&logoColor=white)](#)
[![Build](https://img.shields.io/badge/Build-Maven%20WAR-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)](#)

<p align="center">
  <img src="docs/banner.jpeg" alt="Jakarta EE JSP Mini-Hub Preview" width="100%">
</p>

> A clean, responsive **Jakarta EE / JSP** mini web application combining a central hub dashboard (`index.jsp`), a server-side arithmetic calculator (`calculator.jsp`), and a personal profile & stack form (`InfoPerso.jsp`)—built as a stepping stone toward an MVC servlet architecture.

---

## ✨ Features

* 🏠 **Hub Dashboard (`index.jsp`)**: Responsive dark-card layout displaying navigation entry points, formatted profile summaries with language badges, and server-side calculation results (including divide-by-zero and invalid-number handling).
* 🧮 **Server-Side Calculator (`calculator.jsp`)**: Supports addition (`+`), subtraction (`-`), multiplication (`×`), and division (`÷`) with decimal inputs (`step="any"`) and `POST` submission.
* 🧑‍💻 **Personal Info Form (`InfoPerso.jsp`)**: Captures name, age, gender (`homme` / `femme`), and multi-select programming languages (`Java`, `PHP`, `Python`, `Rust`) with reset support.
* 🔗 **Servlet Bridge**: Includes a direct link to `/hello-servlet` for testing servlet routing alongside JSP views.[cite: 1, 2, 3]

---

## 🗂️ Project Structure

```text
jakarta-jsp-mini-hub/
├── images/
│   └── banner.png             # Project preview / banner image
├── pom.xml
├── Dockerfile                 # Optional: Tomcat containerization
├── README.md
└── src/
    └── main/
        ├── java/
        │   └── ...            # HelloServlet (and future MVC Servlets/Beans)
        └── webapp/
            ├── index.jsp
            ├── calculator.jsp
            ├── InfoPerso.jsp
            └── css/
                └── style.css  # Recommended shared stylesheet
```

---

## 🚀 Quick Start (Local Development)

### Prerequisites
* ☕ **JDK** (17+ recommended for modern Jakarta EE containers)
* 📦 **Apache Maven** (for building the `.war` artifact)
* 🗄️ **Servlet Container**: Apache Tomcat or WildFly (configured in IntelliJ IDEA Ultimate)

### Build & Run
1. **Clone the repository**
   ```bash
   git clone [https://github.com/SaadMon/JSP-infos-entry-calculator.git](https://github.com/SaadMon/JSP-infos-entry-calculator.git)
   cd JSP-infos-entry-calculator
   ```
2. **Package the WAR archive**
   ```bash
   mvn clean package
   ```
3. **Deploy**
   * **IntelliJ IDEA**: Attach a local Tomcat/WildFly run configuration, deploy the generated artifact, and open `http://localhost:8080/<context-path>/`.
   * **Docker (optional)**:
     ```bash
     docker build -t jsp-mini-hub .
     docker run --rm -p 8080:8080 jsp-mini-hub
     ```

---

## ⚠️ Deployment Note (GitHub Pages vs. Containers)

* ❌ **GitHub Pages** only hosts static files (HTML/CSS/JS) and **cannot execute JSP or Servlets**.
* ✅ Use **GitHub** for source control, documentation, and CI checks, and deploy the compiled `.war` (or Docker image) to a Java-capable host or local container runtime.

---

## 🛠️ Roadmap & Optimizations

* 🎨 **Centralize Styling**: Move inline `<style>` blocks into `src/main/webapp/css/style.css` and link via `${pageContext.request.contextPath}/css/style.css`.
* 🧩 **Refactor to MVC**: Extract calculation and profile handling into `@WebServlet` controllers and `HttpSession` / request-scoped JavaBeans.
* 🛡️ **XSS Hardening**: Replace raw scriptlet output (`<%= ... %>`) with JSTL `<c:out>` / EL escaping.
* ✅ **Validation & Tests**: Add server-side bean validation and unit tests for arithmetic edge cases.

---

## 👤 Author

**Saad Mouncif** — Master's Student in Data Science & Software Engineering (WISD)
