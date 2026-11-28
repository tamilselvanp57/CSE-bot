# Chitti AI – Intelligent Multi-Agent Virtual Robot

![Chitti AI Interface & Architecture](./client/public/readme.png)

![Milestone](https://img.shields.io/badge/Milestone-3%20Completed-success)
![Cloud](https://img.shields.io/badge/Cloud-AWS-orange)
![Containerization](https://img.shields.io/badge/Container-Docker-blue)
![Orchestration](https://img.shields.io/badge/Orchestration-Kubernetes-326CE5)
![Next Milestone](https://img.shields.io/badge/Next-CI%2FCD%20Pipeline-purple)

---

## 1. Overview & Description

**Chitti AI** (inspired by Superstar Rajinikanth's iconic Enthiran robot – *"Speed 1 Terahertz, Memory 1 Zettabyte!"*) is an intelligent, multi-agent virtual robot assistant designed for the **Department of Computer Science & Engineering (CSE)** at **Sri Eshwar College of Engineering (SECE)**.

Built using React 19, Vite, Tailwind CSS v4, FastAPI, LangChain and PostgreSQL, Chitti AI delivers context-grounded assistance across department governance, academic planning, programming mentorship and career development.

The system utilizes a **Supervisor Router** that inspects incoming user queries and dynamically delegates them to one of five specialised domain AI agents.

### AI Agent Architecture

1. **Faculty Directory Specialist (`faculty_agent`)** – Provides information about professors, Head of Department (HoD), designations, research domains, email contacts and committee leadership.
2. **Curriculum & Syllabus Specialist (`curriculum_agent`)** – Guides students through semester course distributions, course syllabi, professional electives, industry-offered courses and credit requirements.
3. **CS Programming & Algorithm Tutor (`tutor_agent`)** – Helps students with programming concepts, Python, C++, Java, SQL, data structures, algorithm complexities and code debugging.
4. **Career & Placement Coach (`placement_agent`)** – Provides information about Centres of Excellence, hackathons, skill development labs, student achievements and placement-related information.
5. **Multi-Lingual Virtual Robot Host (`reception_agent`)** – Handles greetings in English, Tamil, Tanglish and Hindi, along with department information and conversational interactions.

---

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React 19, Vite |
| Styling | Tailwind CSS v4 |
| Backend | Python, FastAPI |
| AI Integration | LangChain, AI model integration |
| Database | PostgreSQL |
| Containerisation | Docker |
| Container Registry | Docker Hub |
| Cloud Platform | AWS |
| Managed Kubernetes | Amazon EKS |
| Container Orchestration | Kubernetes |
| Package Management | Helm |
| Public Access | AWS Application Load Balancer |
| Traffic Management | Kubernetes Ingress |
| AWS Integration | IAM, OIDC, IAM Roles for Service Accounts |
| Infrastructure Configuration | Terraform |

---

## 3. Project Architecture

The application follows a frontend–backend architecture supported by a PostgreSQL database and a multi-agent AI system.

### Application Architecture

```mermaid
flowchart TD
    U["User"]
    FE["React Frontend"]
    API["FastAPI Backend"]
    SR["Supervisor Router"]
    AG["Specialised AI Agents"]
    DB[("PostgreSQL Database")]

    U --> FE
    FE --> API
    API --> SR
    SR --> AG
    AG --> DB
    DB --> AG
    AG --> API
    API --> FE
```

The Supervisor Router identifies the intent of incoming requests and directs them to the appropriate specialised agent. The backend handles application logic and database communication.

---

# 4. AWS & Kubernetes Deployment – Milestone 3

The third milestone focused on moving Chitti AI beyond local development and making the application accessible through a public AWS endpoint.

The objective was to containerise the application, deploy it on Amazon EKS, configure the required AWS networking and permissions, and successfully expose the application through an Application Load Balancer.

### 4.1 Deployment Objectives

- Containerise the frontend and backend using Docker.
- Publish application images to Docker Hub.
- Prepare an Amazon EKS environment.
- Deploy application components using Kubernetes.
- Configure IAM permissions and OIDC integration.
- Install the AWS Load Balancer Controller using Helm.
- Configure Kubernetes Ingress for public access.
- Test the application through a public endpoint.
- Understand resource management and cloud cost awareness.

### 4.2 Deployment Architecture

The following diagram represents the architecture used during the successful public demonstration.

```mermaid
flowchart TD
    U["Users / Web Browser"]
    ALB["AWS Application Load Balancer"]
    FE["Frontend Pod - Nginx"]
    BS["Backend Service - ClusterIP"]
    BE["Backend Pod - FastAPI"]
    PS["PostgreSQL Service - ClusterIP"]
    DB[("PostgreSQL Pod")]

    U --> ALB
    ALB --> FE
    FE --> BS
    BS --> BE
    BE --> PS
    PS --> DB

    ING["Kubernetes Ingress"]
    CTRL["AWS Load Balancer Controller"]
    HELM["Helm"]

    ING -. "Ingress configuration" .-> CTRL
    HELM -. "Installs controller" .-> CTRL
    CTRL -. "Creates and manages" .-> ALB

    subgraph EKS["Amazon EKS Cluster"]
        FE
        BS
        BE
        PS
        DB
        ING
        CTRL
    end
```

**How the deployment works:**

1. Users access the application through a browser.
2. The AWS Application Load Balancer receives public HTTP requests.
3. The ALB forwards requests to the frontend pod.
4. Nginx serves the frontend and forwards API requests to the backend service.
5. The backend processes application requests and communicates with PostgreSQL.
6. Kubernetes Services provide stable internal communication between application components.
7. The AWS Load Balancer Controller watches Ingress resources and manages the AWS load balancer configuration.

*Note: The controller manages the load balancer configuration; it does not process normal user application traffic.*

### 4.3 Deployment Workflow

**Stage 1 – Docker Containerisation**

The frontend and backend applications were packaged into Docker images.

This allowed the application components to run in consistent environments and prepared them for deployment on Kubernetes.

**Stage 2 – Docker Hub Image Publishing**

The application images were pushed to Docker Hub.

Published images:

- Backend: `tamilselvanp57/csebot-backend:v2`
- Frontend: `tamilselvanp57/csebot-frontend:v2`

**Stage 3 – AWS Infrastructure Preparation**

An Amazon EKS cluster named `cse-bot-eks` was prepared in the AWS Mumbai region (`ap-south-1`).

The cluster provided the managed Kubernetes control plane, while EC2 worker nodes supplied the compute capacity for running application pods.

**Stage 4 – Kubernetes Application Deployment**

The application components were deployed in the `cse-bot` namespace.

The deployment included:

- Frontend Deployment
- Backend Deployment
- PostgreSQL Deployment
- Frontend Service
- Backend Service
- PostgreSQL Service

Kubernetes Services provided internal communication between the components.

**Stage 5 – IAM and OIDC Configuration**

IAM permissions and OIDC integration were configured to allow the AWS Load Balancer Controller to interact with AWS services.

A Kubernetes service account was associated with an IAM role, following the IAM Roles for Service Accounts (IRSA) approach.

**Stage 6 – Helm and AWS Load Balancer Controller**

Helm was used to install the AWS Load Balancer Controller through its Kubernetes chart.

The controller connects Kubernetes Ingress configuration with AWS load-balancing resources.

**Stage 7 – Ingress and Public Access**

A Kubernetes Ingress resource was created with the following configuration:

- Internet-facing Application Load Balancer
- IP target mode
- HTTP listener on port 80
- Frontend routing
- Application health checks

The AWS Load Balancer Controller processed the Ingress configuration and provisioned an Application Load Balancer.

An AWS-generated DNS endpoint was then available to access the application publicly.

**Stage 8 – Public Application Testing**

The application was accessed through the public DNS endpoint.

The following functionalities were tested:

- Application accessibility
- User login
- Chatbot functionality
- AI-agent interactions
- Frontend and backend communication

The public demonstration was completed successfully.

**Stage 9 – Post-Demonstration Resource Management**

After the demonstration:

- The temporary Kubernetes Ingress was deleted.
- The public Application Load Balancer was removed.
- The EKS worker node group was scaled to zero.
- The worker EC2 instance was terminated.
- The EKS cluster was retained.

This provided practical experience with resource management and reducing unnecessary cloud resource usage after a demonstration.

---

## 5. AWS Services & Tools Used

| Service / Tool | Purpose |
|---|---|
| Amazon EKS | Managed Kubernetes control plane |
| Amazon EC2 | Worker-node compute capacity |
| AWS IAM | Identity and access management |
| OIDC / IRSA | Secure AWS permissions for Kubernetes workloads |
| AWS Load Balancer Controller | Connects Kubernetes Ingress with AWS load balancers |
| Application Load Balancer | Public entry point for application traffic |
| Helm | Installs and manages Kubernetes applications using charts |
| Kubernetes Ingress | Defines external traffic-routing rules |
| Docker | Packages frontend and backend applications |
| Docker Hub | Stores and distributes container images |
| Terraform | Defines AWS infrastructure configuration |

---

## 6. Challenges & Key Learnings

The deployment process involved troubleshooting different layers of cloud infrastructure and Kubernetes networking.

Some important lessons from this milestone:

| Area | What I learned |
|---|---|
| Containerisation | How Docker packages applications for consistent deployment. |
| Kubernetes networking | How Services enable communication between application components. |
| AWS IAM | Why correct permissions are required for cloud service integration. |
| OIDC and IRSA | How Kubernetes workloads can securely obtain AWS permissions. |
| Helm | How charts simplify the installation of Kubernetes components. |
| Ingress | How external traffic-routing rules are configured. |
| Application Load Balancer | How AWS provides a public entry point for applications. |
| Health checks | Why a running pod does not automatically mean a healthy public application. |
| Troubleshooting | How to investigate networking, permissions and deployment issues systematically. |
| Cost management | Why temporary cloud resources should be removed or scaled down when no longer required. |

One of the biggest takeaways was that a successful deployment requires more than just running containers. Networking, permissions, routing, health checks and infrastructure configuration all play important roles.

---

## 7. Current Deployment Status

The public demonstration was successful. After completing the tests, temporary public-access resources and worker capacity were reduced.

| Component | Current Status |
|---|---|
| Amazon EKS Cluster | Retained |
| EKS Worker Node Group | Scaled to zero |
| Demo Worker EC2 Instance | Terminated |
| Public Application Load Balancer | Deleted |
| Public Demo Endpoint | No longer active |
| Application Workloads | Not currently running without worker nodes |

**Note:** The public DNS endpoint was temporary and is no longer active. The EKS cluster was intentionally retained.

---

## 8. Current Limitations & Future Improvements

The deployment was designed as a learning and demonstration environment. The following improvements are planned before considering a production-ready setup.

- **Persistent Database Storage:** PostgreSQL currently uses temporary `emptyDir` storage. A persistent storage solution and backup strategy are required.
- **HTTPS Configuration:** The demonstration used HTTP. A custom domain and valid TLS certificate should be configured.
- **High Availability:** Multiple worker nodes and availability across Availability Zones should be considered.
- **Monitoring and Logging:** Introduce suitable monitoring, logging and alerting.
- **Resource Optimisation:** Review resource requests, limits and autoscaling.
- **Security:** Review IAM permissions, secrets management and network access controls.

---

## 9. Next Milestone – CI/CD Pipeline

The next and final milestone focuses on building a Continuous Integration and Continuous Deployment (CI/CD) pipeline.

The objective is to automate application build, testing, image publishing and deployment, reducing manual intervention.

### Planned CI/CD Workflow

```mermaid
flowchart LR
    A["Developer Pushes Code"] --> B["CI/CD Pipeline"]
    B --> C["Build Docker Images"]
    C --> D["Run Tests"]
    D --> E["Push Images to Registry"]
    E --> F["Deploy to Kubernetes"]
    F --> G["Verify Deployment"]
```

The pipeline tools and implementation details will be documented as part of Milestone 4.

---

## 10. Project Documentation & Demo

The following resources provide additional information about the project and deployment.

- **Application Architecture:** [Architecture Diagram](./ARCHITECTURE_DIAGRAM.md)
- **Client Documentation:** [Client Documentation](./client_documentation/README.md)
- **Server Documentation:** [Server Documentation](./server_documentation/README.md)
- **Agent Workflow:** [Services and Agent Workflow](./SERVICES_AND_AGENT_WORKFLOW.md)
- **Technical Documentation:** [Technical Overview](./technical.md)
- **AWS Deployment Workflow:** [Deployment Documentation](./docs/deployment-workflow.pdf)
- **Architecture Image:** [Deployment Architecture](./docs/architecture.png)
- **Application Demo Video:** [Watch the Demo](ADD_YOUR_VIDEO_LINK_HERE)

---

## 11. Conclusion

Milestone 3 was an important step in taking Chitti AI from local development to a publicly accessible cloud deployment.

Through this implementation, I gained practical experience with Docker, Kubernetes, Amazon EKS, AWS IAM, OIDC, Helm, Kubernetes Ingress and Application Load Balancing.

More importantly, this milestone helped me understand how different cloud and DevOps components work together to deploy and expose a real application.

The journey also reinforced an important lesson: **successful deployment is not just about making an application run; it is about understanding the infrastructure, networking, security, reliability and resource management behind it.**

**Next up: Milestone 4 – Building the CI/CD Pipeline and moving towards an automated DevOps workflow.**

---

*Built as part of my hands-on Cloud and DevOps learning journey.*