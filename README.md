# Currency Exchange Calculator

## 1. Project Description

The Global Currency Converter is a C-based application that allows users to convert an amount from one supported currency into another. I implemented the main conversion functionality in C and also developed a website that provides a graphical interface for performing conversions.

The project demonstrates the use of C, Docker, Kubernetes, Python, HTML, CSS, JavaScript, Git, GitHub, automated testing, and GitHub Actions.

**Note:** The application uses predefined exchange rates and does not retrieve live market rates. Therefore, the displayed conversion results could be different from the actual market rates.

## 2. Supported Currencies

| Currency | Code | Exchange Rate |
|---|---|---:|
| Euro | EUR | 1.00 |
| US Dollar | USD | 1.08 |
| Japanese Yen | JPY | 161.50 |
| British Pound | GBP | 0.84 |
| Chinese Yuan | CNY | 7.80 |
| Swiss Franc | CHF | 0.96 |
| Ethiopian Birr | ETB | 179.452 |

The Euro (EUR) is the base currency.

**Conversion Formula:**

`Converted Amount = (Amount / Source Rate) × Target Rate`

Examples:
- `100 EUR = 108.00 USD`
- `1 EUR = 179.45 ETB`

## 3. Project Structure and File Descriptions

```text
SDO_Project/
│
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── ci-website.yml
│
├── .gitignore
├── .dockerignore
├── currency.c
├── Dockerfile
├── Job.yaml
├── CronJob.yaml
├── test.sh
├── test-web.sh
├── index.html
├── server.py
└── README.md
```

### Explanation of Every File

| File or Folder | Description |
|---|---|
| `.github/` | Contains GitHub configuration files for the project. |
| `.github/workflows/` | Stores the automated GitHub Actions workflows. |
| `ci.yml` | Builds the Docker image and runs the C application tests automatically. |
| `ci-website.yml` | Starts the Python server and runs the website tests automatically. |
| `.gitignore` | Tells Git which files and folders should not be tracked. |
| `.dockerignore` | Prevents unnecessary files from being included in the Docker build context. |
| `currency.c` | Contains the C program that performs currency conversions and validates inputs. |
| `Dockerfile` | Contains the instructions for building the currency calculator Docker image. |
| `Job.yaml` | Defines a Kubernetes Job that runs an individual currency conversion task. |
| `CronJob.yaml` | Defines a Kubernetes CronJob that runs conversion tasks on a schedule. |
| `test.sh` | Tests the currency calculator running inside Docker, including ETB conversions. |
| `test-web.sh` | Tests the website and its currency conversion functionality, including ETB conversions. |
| `index.html` | Provides the frontend interface where users enter amounts and select currencies. |
| `server.py` | Implements the Python backend that handles requests from the website. |
| `README.md` | Documents the project, its structure, requirements, and instructions for running it. |

**Additional local file:** `currency.exe` may be generated when compiling the C program on Windows. It is a locally generated executable and is not required in the GitHub repository.

## 4. Technologies Used

- **C:** Performs currency conversions.
- **Docker:** Packages the C application into a container image.
- **Kubernetes:** Manages individual and scheduled conversion tasks.
- **Python:** Provides the website backend.
- **HTML, CSS and JavaScript:** Build the web interface.
- **Git and GitHub:** Manage version control and store the project.
- **GitHub Actions:** Automates building and testing.

## 5. Requirements

The following tools are required:

- GCC compiler
- Docker Desktop
- Kubernetes and kubectl
- Python 3
- Git
- GitHub account
- Web browser

## 6. Running the Application

### Compile and Run with GCC

```bash
gcc currency.c -o currency -lm
./currency 100 EUR USD
```

### Run with Docker

Build the image:

```bash
docker build -t currency-calculator:1.0 .
```

Run the application:

```bash
docker run --rm currency-calculator:1.0 100 EUR USD
```

Example ETB conversion:

```bash
docker run --rm currency-calculator:1.0 1 EUR ETB
```

### Run the Website

Start the Python server:

```bash
py server.py
```

Open your browser and visit:

```text
http://localhost:8000
```

## 7. Automated Testing

The project includes two test scripts.

**Docker application tests:**

```bash
bash test.sh
```

**Website tests:**

Start the Python server first, then run:

```bash
bash test-web.sh
```

The tests check currency conversions, including ETB, website functionality, and invalid inputs.

## 8. Kubernetes

Apply the individual conversion Job:

```bash
kubectl apply -f Job.yaml
```

Apply the scheduled CronJob:

```bash
kubectl apply -f CronJob.yaml
```

Check Kubernetes resources:

```bash
kubectl get jobs
kubectl get cronjobs
kubectl get pods
```

## 9. Git and GitHub Actions

Git tracks project changes, while GitHub stores the repository.

Useful Git commands:

```bash
git status
git add .
git commit -m "Describe your changes"
git push origin project-root:main
```

GitHub Actions provides two automated workflows:

- `ci.yml`: Builds the Docker image and tests the application.
- `ci-website.yml`: Starts the Python server and tests the website.

Both workflows run when changes are pushed to `main` or when a pull request targets `main`.

## 10. Conclusion

This project demonstrates how different software development and operations technologies work together to develop, package, run, test, and automate an application.

It combines C programming, Docker containerization, Kubernetes orchestration, web development, automated testing, version control, and Continuous Integration.