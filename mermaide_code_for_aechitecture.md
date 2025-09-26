%%{init: {'themeVariables': { 'width': '18000'}}}%%
flowchart TB
  %% Top-down layout (TB = Top to Bottom)

  user[User / Browser]

  subgraph aws[AWS us-east-1]
    direction TB

    subgraph vpc[VPC 10.0.0.0/16]
      direction TB

      %% ---- ALB & Gateways vertically aligned ----
      subgraph sg_alb[SG: ALB 80/443 from Internet]
        alb[Application Load Balancer]
      end

      igw[Internet Gateway]
      nat[NAT Gateway]

      %% ---- Target Group ----
      tgr[Target Group / health check]

      %% ---- Private Subnets ----
      subgraph pri[Private Subnets]
        direction LR

        subgraph priA[Private Subnet A]
          taskA[ECS Task<br/>Container: sergeservice/d387-sanaba1<br/>Port: 8080]
        end

        subgraph priB[Private Subnet B]
          taskB[ECS Task<br/>Container: sergeservice/d387-sanaba1<br/>Port: 8080]
        end
      end

      %% ---- ECS Service ----
      subgraph sg_svc[SG: Service 8080 from ALB]
        svc[ECS Service Fargate]
      end

    end
  end

  %% ====== FLOWS ======
  user -->|HTTP/HTTPS| alb
  alb --> tgr
  tgr --> svc
  svc --> taskA
  svc --> taskB

  %% Placement links (vertical flow)
  alb --> igw
  igw --> nat
  nat --> svc
