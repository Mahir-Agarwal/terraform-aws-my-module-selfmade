# 📦 Terraform Custom VPC Module

## 🚀 Overview (Desi Samjhaav)

Last 14 parts me humne dekha tha ki **Terraform modules ka use kaise karte hain** — yani kisi aur ke banaye huye modules ko use karke resources create karna.

👉 Ab is part me:
- Hum **khud ka module bana rahe hain**
- Aur dekhenge ki usko **public ya private kaise publish karte hain internet pe**

Yaha hum ek **VPC module** bana rahe hain jo reusable hoga 💪

---

## 🎯 Kya bana rahe hain?

Ek aisa module jo:
- VPC create kare
- Multiple subnets allow kare
- Public & Private subnet handle kare
- Internet Gateway & Route Table automatically manage kare

---

## 📋 Requirements (Desi Version)

- User se **VPC ka CIDR block lena hai**
- User multiple subnets create kar sake
- Har subnet ke liye:
  - CIDR block user dega
  - Availability Zone (AZ) user dega
- User decide karega subnet:
  - **Public hai ya Private**
  - (default = Private)
- Agar subnet public hai:
  - Internet Gateway (IGW) create hoga
  - Route table attach hoga

---

## 🧠 Module Structure

```
module/vpc/
│── main.tf
│── variables.tf
│── outputs.tf
│── README.md
```

---

## ⚙️ Usage

```hcl
module "my-vpc" {
  
  source = "./module/vpc"

  cidr_config = {
    cidr_block = "10.0.0.0/16"
    name = "My vpc using module"
  }

  subnet_config = {
    public_subnet ={
      cidr_block = "10.0.1.0/24"
      zone = "ap-south-1a" 
      public = true
    } 
    private_subnet = {
       cidr_block = "10.0.2.0/24"
       zone = "ap-south-1a" 
    }
  }

}
```

---

## ⚡ Kaise kaam karta hai (Flow)

1. VPC create hota hai using `cidr_config`
2. Subnets create hote hain using `subnet_config`
3. Agar subnet `public = true`:
   - Internet Gateway create hota hai
   - Route Table ban ke subnet se attach hota hai
4. Private subnet default private hi rahta hai

---

## 🌍 Terraform Module Publish Ka Process

### 🔹 Option 1: GitHub pe publish (Most Common)

### Step 1: Repo banao
- GitHub pe jao
- New repository create karo  
👉 Example: `terraform-aws-vpc-module` IMP NAME START WITH ***"terraform-aws-*-"***

---

### Step 2: Apna module push karo

```bash
git init
git add .
git commit -m "Initial commit - VPC module"
git branch -M main
git remote add origin https://github.com/username/terraform-aws-vpc-module.git
git push -u origin main
```

---

### Step 3: Version tag karo (IMPORTANT)

```bash
git tag v1.0.0
git push origin v1.0.0
```

👉 Terraform modules me versioning important hoti hai

---

### Step 4: Use from GitHub

```hcl
module "my-vpc" {
  source = "git::https://github.com/username/terraform-aws-vpc-module.git?ref=v1.0.0"
}
```

---

## 🌐 Option 2: Terraform Registry (Professional Way)

### Requirements:
Repo name format:
```
terraform-<provider>-<name>
```

Example:
```
terraform-aws-vpc
```

---

### Steps:
1. GitHub repo ready rakho
2. Terraform Registry pe login karo
3. "Publish Module" pe click karo
4. GitHub repo select karo
5. Version tag hona chahiye (v1.0.0)

---

### Use after publishing:

```hcl
module "my-vpc" {
  source  = "username/vpc/aws"
  version = "1.0.0"
}
```

---

## 🔐 Public vs Private Module

| Type     | Meaning |
|----------|--------|
| Public   | Sab use kar sakte hain |
| Private  | Sirf tum ya organization use karegi |

👉 Private ke liye:
- GitHub private repo use karo
- Terraform Cloud/Enterprise use hota hai

---

## 🧾 Notes (Exam + Revision)

- Module = reusable Terraform code
- Inputs = variables.tf
- Outputs = outputs.tf
- Logic = main.tf
- Versioning = MUST
- Public module = reusable across projects

---

## 🧠 Pro Tip

- Hamesha README likho
- Example usage do
- Variables explain karo
- Outputs mention karo